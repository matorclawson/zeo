//! `zeo host migrate-apply PLAN.json` moves each planned entry into ZEO_ROOT, and
//! `zeo host migrate-revert PLAN.json` undoes a same-device move (SOW 26, migration rehearsal).
//!
//! The whole plan must be clean first, or nothing happens. Only trees owned entirely by the running
//! account are moved; a foreign tree is moved by its own owner.
//!
//! - Same device (Architect ruling, OAI 8976414e): the source is renamed into place, which needs no
//!   space, and a symbolic link to the new path is left at the old one until retirement, so jobs
//!   that still name the old path keep working and `migrate-revert` can put it back.
//! - Across devices: the source is copied into `ZEO_ROOT/tmp/zeo-migrate.<key>` (a leftover stage
//!   from an interrupted run is discarded), compared entry by entry (type, mode, size, file mtime,
//!   SHA-256, link target) and placed by a rename that never replaces anything. The source is
//!   never changed.
//!
//! Reruns are safe: a destination that already matches its copied source, or an old path that is
//! already a link to its destination, is reported `already_migrated`; an old path missing while
//! its destination exists (interrupted between rename and link) gets its link back.

use std::{
    fs::{self, File},
    io::{self, Read},
    os::unix::{
        ffi::OsStrExt,
        fs::{MetadataExt, PermissionsExt},
    },
    path::{Path, PathBuf},
};

use rustix::fs::{renameat_with, RenameFlags, Timestamps, CWD};
use serde::Serialize;
use sha2::{Digest, Sha256};

use crate::migrate::{plan, Planned, Request};

#[derive(Debug, Serialize, PartialEq)]
pub(super) struct Applied {
    pub(super) destination: PathBuf,
    pub(super) status: &'static str,
}

enum Action {
    Rename,
    Copy,
    Done,
    RestoreLink,
}

pub(super) fn apply(root: &Path, requests: &[Request]) -> io::Result<Vec<Applied>> {
    let uid = rustix::process::getuid().as_raw();
    let planned = plan(root, requests)?;
    let mut work = Vec::new();
    for entry in &planned {
        let action = match entry.status {
            "ok" if entry.cross_device => Action::Copy,
            "ok" => Action::Rename,
            "collision" if same_tree(&entry.source, &entry.destination)? => Action::Done,
            "symlink_source" if links_to(&entry.source, &entry.destination)? => Action::Done,
            "missing_source" if owned_dir(&entry.destination, uid) => Action::RestoreLink,
            status => return Err(refuse(entry, status)),
        };
        if matches!(action, Action::Rename | Action::Copy)
            && (entry.owner_uid != Some(uid) || entry.mixed_owners)
        {
            return Err(refuse(
                entry,
                "not owned entirely by this account; run as its owner",
            ));
        }
        work.push((entry, action));
    }
    let mut out = Vec::new();
    for (entry, action) in work {
        let status = match action {
            Action::Rename => {
                rename_and_link(&entry.source, &entry.destination)?;
                "renamed"
            }
            Action::Copy => {
                migrate(root, entry)?;
                "copied"
            }
            Action::Done => "already_migrated",
            Action::RestoreLink => {
                std::os::unix::fs::symlink(&entry.destination, &entry.source)?;
                "link_restored"
            }
        };
        out.push(Applied {
            destination: entry.destination.clone(),
            status,
        });
    }
    Ok(out)
}

/// Undoes same-device moves: where the old path is a link to its destination, the link is removed
/// and the destination renamed back. Entries never moved are reported `not_migrated`.
pub(super) fn revert(root: &Path, requests: &[Request]) -> io::Result<Vec<Applied>> {
    let uid = rustix::process::getuid().as_raw();
    let planned = plan(root, requests)?;
    for entry in &planned {
        let moved = links_to(&entry.source, &entry.destination)?;
        if moved && !owned_dir(&entry.destination, uid) {
            return Err(refuse(entry, "destination is not this account's directory"));
        }
    }
    let mut out = Vec::new();
    for entry in &planned {
        let status = if links_to(&entry.source, &entry.destination)? {
            fs::remove_file(&entry.source)?;
            if let Err(error) = renameat_with(
                CWD,
                &entry.destination,
                CWD,
                &entry.source,
                RenameFlags::NOREPLACE,
            ) {
                std::os::unix::fs::symlink(&entry.destination, &entry.source)?;
                return Err(error.into());
            }
            "reverted"
        } else {
            "not_migrated"
        };
        out.push(Applied {
            destination: entry.destination.clone(),
            status,
        });
    }
    Ok(out)
}

fn rename_and_link(source: &Path, destination: &Path) -> io::Result<()> {
    if let Some(parent) = destination.parent() {
        fs::create_dir_all(parent)?;
    }
    renameat_with(CWD, source, CWD, destination, RenameFlags::NOREPLACE)?;
    std::os::unix::fs::symlink(destination, source)
}

fn links_to(path: &Path, target: &Path) -> io::Result<bool> {
    match fs::symlink_metadata(path) {
        Ok(meta) if meta.file_type().is_symlink() => Ok(fs::read_link(path)? == target),
        Ok(_) => Ok(false),
        Err(error) if error.kind() == io::ErrorKind::NotFound => Ok(false),
        Err(error) => Err(error),
    }
}

fn owned_dir(path: &Path, uid: u32) -> bool {
    fs::symlink_metadata(path).is_ok_and(|meta| meta.is_dir() && meta.uid() == uid)
}

fn refuse(entry: &Planned, why: &str) -> io::Error {
    io::Error::new(
        io::ErrorKind::InvalidInput,
        format!(
            "{} -> {}: {why}; nothing was migrated",
            entry.source.display(),
            entry.destination.display()
        ),
    )
}

fn migrate(root: &Path, entry: &Planned) -> io::Result<()> {
    let stage = stage_path(root, &entry.destination);
    match fs::symlink_metadata(&stage) {
        // Ours, from an interrupted run: discard and copy again.
        Ok(meta) if meta.is_dir() && meta.uid() == rustix::process::getuid().as_raw() => {
            fs::remove_dir_all(&stage)?
        }
        Ok(_) => {
            return Err(io::Error::other(format!(
                "{} exists and is not this account's stage directory",
                stage.display()
            )))
        }
        Err(error) if error.kind() == io::ErrorKind::NotFound => {}
        Err(error) => return Err(error),
    }
    fs::create_dir(&stage)?;
    fs::set_permissions(&stage, fs::Permissions::from_mode(0o700))?;
    let payload = stage.join("payload");
    let result = copy_tree(&entry.source, &payload)
        .and_then(|()| {
            if same_tree(&entry.source, &payload)? {
                Ok(())
            } else {
                Err(io::Error::other("staged copy does not match its source"))
            }
        })
        .and_then(|()| {
            if let Some(parent) = entry.destination.parent() {
                fs::create_dir_all(parent)?;
            }
            renameat_with(
                CWD,
                &payload,
                CWD,
                &entry.destination,
                RenameFlags::NOREPLACE,
            )
            .map_err(io::Error::from)
        });
    fs::remove_dir_all(&stage)?;
    result
}

/// A stable stage name per destination, so a rerun finds an interrupted stage.
fn stage_path(root: &Path, destination: &Path) -> PathBuf {
    let key = Sha256::digest(destination.as_os_str().as_bytes());
    let hex: String = key[..8].iter().map(|byte| format!("{byte:02x}")).collect();
    root.join("tmp").join(format!("zeo-migrate.{hex}"))
}

fn copy_tree(from: &Path, to: &Path) -> io::Result<()> {
    let meta = fs::symlink_metadata(from)?;
    let kind = meta.file_type();
    if kind.is_symlink() {
        std::os::unix::fs::symlink(fs::read_link(from)?, to)?;
        return Ok(());
    }
    if kind.is_dir() {
        fs::create_dir(to)?;
        for entry in fs::read_dir(from)? {
            let entry = entry?;
            copy_tree(&entry.path(), &to.join(entry.file_name()))?;
        }
    } else if kind.is_file() {
        let mut source = File::open(from)?;
        let mut out = File::options().write(true).create_new(true).open(to)?;
        io::copy(&mut source, &mut out)?;
        out.sync_all()?;
    } else {
        return Err(io::Error::other(format!(
            "{} is not a file, directory or symbolic link",
            from.display()
        )));
    }
    fs::set_permissions(to, fs::Permissions::from_mode(meta.mode() & 0o7777))?;
    // Directories get their times after their children, so adding children does not move them.
    let times = Timestamps {
        last_access: rustix::fs::Timespec {
            tv_sec: meta.atime(),
            tv_nsec: meta.atime_nsec() as _,
        },
        last_modification: rustix::fs::Timespec {
            tv_sec: meta.mtime(),
            tv_nsec: meta.mtime_nsec() as _,
        },
    };
    rustix::fs::utimensat(CWD, to, &times, rustix::fs::AtFlags::SYMLINK_NOFOLLOW)?;
    Ok(())
}

/// True when `copy` holds the same tree as `source`: names, types, modes, sizes, file mtimes,
/// contents and link targets. Directory mtimes are not compared.
fn same_tree(source: &Path, copy: &Path) -> io::Result<bool> {
    let (a, b) = match (fs::symlink_metadata(source), fs::symlink_metadata(copy)) {
        (Ok(a), Ok(b)) => (a, b),
        (_, Err(error)) if error.kind() == io::ErrorKind::NotFound => return Ok(false),
        (Err(error), _) | (_, Err(error)) => return Err(error),
    };
    if a.file_type() != b.file_type() {
        return Ok(false);
    }
    if a.file_type().is_symlink() {
        return Ok(fs::read_link(source)? == fs::read_link(copy)?);
    }
    if a.mode() & 0o7777 != b.mode() & 0o7777 {
        return Ok(false);
    }
    if a.is_dir() {
        let names = |dir: &Path| -> io::Result<Vec<_>> {
            let mut names = fs::read_dir(dir)?
                .map(|entry| entry.map(|entry| entry.file_name()))
                .collect::<io::Result<Vec<_>>>()?;
            names.sort();
            Ok(names)
        };
        let names_a = names(source)?;
        if names_a != names(copy)? {
            return Ok(false);
        }
        for name in names_a {
            if !same_tree(&source.join(&name), &copy.join(&name))? {
                return Ok(false);
            }
        }
        return Ok(true);
    }
    Ok(a.len() == b.len()
        && (a.mtime(), a.mtime_nsec()) == (b.mtime(), b.mtime_nsec())
        && digest(source)? == digest(copy)?)
}

fn digest(path: &Path) -> io::Result<[u8; 32]> {
    let mut file = File::open(path)?;
    let mut hasher = Sha256::new();
    let mut buffer = vec![0; 64 * 1024];
    loop {
        let read = file.read(&mut buffer)?;
        if read == 0 {
            return Ok(hasher.finalize().into());
        }
        hasher.update(&buffer[..read]);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    struct Setup {
        _fixture: crate::audit::Fixture,
        base: PathBuf,
        root: PathBuf,
    }

    fn setup() -> Setup {
        let fixture = crate::audit::Fixture::new();
        let base = fixture.0.clone();
        let root = base.join("root");
        for dir in ["root/jobs", "root/tmp", "old/gate/sub"] {
            fs::create_dir_all(base.join(dir)).unwrap();
        }
        fs::write(base.join("old/gate/run.sh"), b"#!/bin/sh\necho hi\n").unwrap();
        fs::set_permissions(
            base.join("old/gate/run.sh"),
            fs::Permissions::from_mode(0o750),
        )
        .unwrap();
        fs::write(base.join("old/gate/sub/data"), vec![7u8; 200_000]).unwrap();
        std::os::unix::fs::symlink("sub/data", base.join("old/gate/latest")).unwrap();
        fs::set_permissions(base.join("old/gate/sub"), fs::Permissions::from_mode(0o700)).unwrap();
        Setup {
            _fixture: fixture,
            base,
            root,
        }
    }

    fn request(s: &Setup, destination: &str) -> Request {
        Request {
            source: s.base.join("old/gate"),
            destination: PathBuf::from(destination),
        }
    }

    fn tmp_empty(s: &Setup) -> bool {
        fs::read_dir(s.root.join("tmp")).unwrap().next().is_none()
    }

    fn entry(s: &Setup, destination: &str) -> Planned {
        plan(&s.root, &[request(s, destination)]).unwrap().remove(0)
    }

    #[test]
    fn same_device_renames_links_reruns_and_reverts() {
        let s = setup();
        let source = s.base.join("old/gate");
        let dest = s.root.join("work/seat/gate");
        let reference = s.base.join("reference");
        copy_tree(&source, &reference).unwrap();

        let applied = apply(&s.root, &[request(&s, "work/seat/gate")]).unwrap();
        assert_eq!(applied[0].status, "renamed");
        assert_eq!(fs::read_link(&source).unwrap(), dest);
        assert!(same_tree(&reference, &dest).unwrap());
        assert!(source.join("run.sh").exists(), "old path still resolves");
        assert!(tmp_empty(&s));

        let again = apply(&s.root, &[request(&s, "work/seat/gate")]).unwrap();
        assert_eq!(again[0].status, "already_migrated");

        // Interrupted between rename and link: the link comes back.
        fs::remove_file(&source).unwrap();
        let repaired = apply(&s.root, &[request(&s, "work/seat/gate")]).unwrap();
        assert_eq!(repaired[0].status, "link_restored");
        assert_eq!(fs::read_link(&source).unwrap(), dest);

        let reverted = revert(&s.root, &[request(&s, "work/seat/gate")]).unwrap();
        assert_eq!(reverted[0].status, "reverted");
        assert!(fs::symlink_metadata(&source).unwrap().is_dir());
        assert!(!dest.exists());
        assert!(same_tree(&reference, &source).unwrap());
        let twice = revert(&s.root, &[request(&s, "work/seat/gate")]).unwrap();
        assert_eq!(twice[0].status, "not_migrated");
    }

    #[test]
    fn refuses_whole_plan_on_any_bad_entry_or_differing_destination() {
        let s = setup();
        fs::create_dir_all(s.root.join("jobs/taken")).unwrap();
        let error = apply(
            &s.root,
            &[request(&s, "jobs/fine"), request(&s, "jobs/taken")],
        )
        .unwrap_err();
        assert!(error.to_string().contains("collision"), "{error}");
        assert!(!s.root.join("jobs/fine").exists(), "nothing migrated");
        assert!(fs::symlink_metadata(s.base.join("old/gate"))
            .unwrap()
            .is_dir());
        let error = apply(&s.root, &[request(&s, "home/gate")]).unwrap_err();
        assert!(error.to_string().contains("outside_layout"), "{error}");
        assert!(tmp_empty(&s));
    }

    #[test]
    fn copy_path_verifies_and_recovers_from_an_interrupted_stage() {
        let s = setup();
        let planned = entry(&s, "jobs/gate");
        let stale = stage_path(&s.root, &s.root.join("jobs/gate"));
        fs::create_dir_all(stale.join("payload/half")).unwrap();
        fs::write(stale.join("payload/half/partial"), b"cut short").unwrap();
        migrate(&s.root, &planned).unwrap();
        assert!(same_tree(&s.base.join("old/gate"), &s.root.join("jobs/gate")).unwrap());
        assert!(
            fs::symlink_metadata(s.base.join("old/gate"))
                .unwrap()
                .is_dir(),
            "source kept"
        );
        assert!(tmp_empty(&s));
        // A rerun over the identical copy is already done.
        let again = apply(&s.root, &[request(&s, "jobs/gate")]).unwrap();
        assert_eq!(again[0].status, "already_migrated");
    }
}
