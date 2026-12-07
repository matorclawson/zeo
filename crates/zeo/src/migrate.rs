//! `zeo host migrate-plan PLAN.json`: the read-only dry run for moving existing entries into
//! ZEO_ROOT (SOW 26, migration rehearsal). Nothing is created, copied or removed.
//!
//! PLAN.json is `[{"source": "/abs/path", "destination": "jobs/name"}, ...]`. Each destination is
//! relative to ZEO_ROOT and must sit inside one of its approved top-level folders. For every entry
//! the report states the source's owning uid, whether its tree has mixed owners, its size and entry
//! count, whether the move crosses devices (so it needs copy, verify, then retire) and one status:
//! `ok`, `collision`, `duplicate_destination`, `missing_source`, `symlink_source`,
//! `outside_layout` or `unreadable`.

use std::{
    collections::BTreeSet,
    fs, io,
    os::unix::fs::MetadataExt,
    path::{Component, Path, PathBuf},
};

use serde::{Deserialize, Serialize};

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
pub(super) struct Request {
    pub(super) source: PathBuf,
    pub(super) destination: PathBuf,
}

#[derive(Debug, Serialize, PartialEq)]
pub(super) struct Planned {
    pub(super) source: PathBuf,
    pub(super) destination: PathBuf,
    pub(super) status: &'static str,
    pub(super) owner_uid: Option<u32>,
    pub(super) mixed_owners: bool,
    pub(super) bytes: u64,
    pub(super) entries: u64,
    pub(super) cross_device: bool,
}

const MAX_PLAN: u64 = 1024 * 1024;

pub(super) fn plan_file(root: &Path, file: &Path) -> io::Result<Vec<Planned>> {
    plan(root, &read_requests(file)?)
}

pub(super) fn read_requests(file: &Path) -> io::Result<Vec<Request>> {
    let mut bytes = Vec::new();
    io::Read::read_to_end(
        &mut io::Read::take(fs::File::open(file)?, MAX_PLAN + 1),
        &mut bytes,
    )?;
    if bytes.len() as u64 > MAX_PLAN {
        return Err(io::Error::new(
            io::ErrorKind::InvalidData,
            "plan is too large",
        ));
    }
    serde_json::from_slice(&bytes)
        .map_err(|error| io::Error::new(io::ErrorKind::InvalidData, error))
}

pub(super) fn plan(root: &Path, requests: &[Request]) -> io::Result<Vec<Planned>> {
    let root_dev = fs::metadata(root)?.dev();
    let mut seen = BTreeSet::new();
    let mut out = Vec::new();
    for request in requests {
        let destination = root.join(&request.destination);
        let mut planned = Planned {
            source: request.source.clone(),
            destination: destination.clone(),
            status: "ok",
            owner_uid: None,
            mixed_owners: false,
            bytes: 0,
            entries: 0,
            cross_device: false,
        };
        planned.status = if !inside_layout(&request.destination) || !request.source.is_absolute() {
            "outside_layout"
        } else if !seen.insert(destination.clone()) {
            "duplicate_destination"
        } else {
            match fs::symlink_metadata(&request.source) {
                Err(error) if error.kind() == io::ErrorKind::NotFound => "missing_source",
                Err(_) => "unreadable",
                Ok(meta) if meta.file_type().is_symlink() => "symlink_source",
                Ok(meta) => {
                    planned.owner_uid = Some(meta.uid());
                    planned.cross_device = meta.dev() != root_dev;
                    let walked = measure(&request.source, meta.uid(), &mut planned);
                    if walked.is_err() {
                        "unreadable"
                    } else if fs::symlink_metadata(&destination).is_ok() {
                        "collision"
                    } else {
                        "ok"
                    }
                }
            }
        };
        out.push(planned);
    }
    Ok(out)
}

/// Destinations stay inside an approved top-level folder, without traversal, and never replace
/// the folder itself.
fn inside_layout(destination: &Path) -> bool {
    let mut parts = destination.components();
    let top = match parts.next() {
        Some(Component::Normal(top)) => top,
        _ => return false,
    };
    zeo_paths::ROOT_DIRS.iter().any(|dir| top == *dir)
        && parts.clone().next().is_some()
        && parts.all(|part| matches!(part, Component::Normal(_)))
}

/// Sums sizes and entries without following symbolic links, and notes foreign owners.
fn measure(path: &Path, owner: u32, planned: &mut Planned) -> io::Result<()> {
    let meta = fs::symlink_metadata(path)?;
    planned.entries += 1;
    planned.mixed_owners |= meta.uid() != owner;
    if meta.is_dir() {
        for entry in fs::read_dir(path)? {
            measure(&entry?.path(), owner, planned)?;
        }
    } else {
        planned.bytes += meta.len();
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn request(source: &Path, destination: &str) -> Request {
        Request {
            source: source.to_owned(),
            destination: PathBuf::from(destination),
        }
    }

    #[test]
    fn plans_each_entry_with_one_status_and_changes_nothing() {
        let fixture = crate::audit::Fixture::new();
        let base = &fixture.0;
        let root = base.join("root");
        for dir in ["root/jobs/taken", "old/gate/sub", "old/empty"] {
            fs::create_dir_all(base.join(dir)).unwrap();
        }
        fs::write(base.join("old/gate/a"), b"12345").unwrap();
        fs::write(base.join("old/gate/sub/b"), b"678").unwrap();
        std::os::unix::fs::symlink(base.join("old/gate"), base.join("old/link")).unwrap();
        let before = snapshot(base);

        let requests = [
            request(&base.join("old/gate"), "jobs/gate"),
            request(&base.join("old/empty"), "jobs/taken"),
            request(&base.join("old/empty"), "jobs/gate"),
            request(&base.join("old/absent"), "jobs/absent"),
            request(&base.join("old/link"), "jobs/link"),
            request(&base.join("old/empty"), "home/x"),
            request(&base.join("old/empty"), "jobs/../escape"),
            request(&base.join("old/empty"), "jobs"),
            request(Path::new("relative"), "jobs/rel"),
        ];
        let planned = plan(&root, &requests).unwrap();
        let statuses: Vec<_> = planned.iter().map(|p| p.status).collect();
        assert_eq!(
            statuses,
            [
                "ok",
                "collision",
                "duplicate_destination",
                "missing_source",
                "symlink_source",
                "outside_layout",
                "outside_layout",
                "outside_layout",
                "outside_layout",
            ]
        );
        let gate = &planned[0];
        assert_eq!((gate.bytes, gate.entries), (8, 4));
        assert_eq!(gate.destination, root.join("jobs/gate"));
        assert_eq!(gate.owner_uid, Some(rustix::process::getuid().as_raw()));
        assert!(!gate.mixed_owners && !gate.cross_device);
        assert_eq!(snapshot(base), before, "a dry run must not change anything");
    }

    fn snapshot(dir: &Path) -> Vec<(PathBuf, u64)> {
        let mut out = Vec::new();
        for entry in fs::read_dir(dir).unwrap() {
            let path = entry.unwrap().path();
            let meta = fs::symlink_metadata(&path).unwrap();
            out.push((path.clone(), meta.len()));
            if meta.is_dir() {
                out.extend(snapshot(&path));
            }
        }
        out.sort();
        out
    }
}
