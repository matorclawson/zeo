use std::{
    ffi::{CStr, OsStr},
    fs::File,
    io::{self, Read, Seek, SeekFrom},
    os::{fd::OwnedFd, unix::ffi::OsStrExt},
    path::{Path, PathBuf},
    time::{Duration, Instant, UNIX_EPOCH},
};

use rustix::{
    fs::{self, AtFlags, FileType, Mode, OFlags, Stat},
    process::geteuid,
};
use serde::Deserialize;
use sha2::{Digest, Sha256};

use crate::{
    audit::{Finding, Rule},
    directories::{open_directory, DIRECTORY},
};

const DAY: u64 = 86_400;
const HOUR: u64 = 3_600;
pub(super) const TEAM_ID: &str = "4CY8NU24K8";
const REGULAR: OFlags = OFlags::RDONLY
    .union(OFlags::NONBLOCK)
    .union(OFlags::NOFOLLOW)
    .union(OFlags::CLOEXEC);

pub(super) struct Scan {
    pub rule: Rule,
    pub findings: Vec<Finding>,
}

impl Scan {
    fn new() -> Self {
        Self {
            rule: Rule {
                status: "ran",
                count: 0,
                error: None,
            },
            findings: Vec::new(),
        }
    }

    fn partial(&mut self, error: io::Error) {
        self.rule.status = "partial";
        let reason = super::audit::error_code(&error);
        if self.rule.error.is_none() || reason == "timeout" {
            self.rule.error = Some(reason);
        }
    }

    fn finding(
        &mut self,
        rule: &'static str,
        code: &'static str,
        path: &Path,
        since: u64,
        deleted: bool,
        tool: String,
    ) {
        self.rule.count += 1;
        if let Some(path) = super::audit::report_path(path) {
            self.findings.push(Finding {
                rule,
                code,
                path: path.into(),
                tool,
                since,
                deleted,
            });
        }
    }
}

struct Entry<'a> {
    parent: &'a OwnedFd,
    name: &'a CStr,
    path: &'a Path,
    stat: Stat,
}

struct Walker<'a> {
    scan: Scan,
    exclude: &'a [&'a Path],
    deadline: Instant,
}

impl<'a> Walker<'a> {
    fn new(exclude: &'a [&'a Path]) -> Self {
        Self {
            scan: Scan::new(),
            exclude,
            deadline: Instant::now() + Duration::from_secs(300),
        }
    }

    fn root(
        &mut self,
        path: &Path,
        visit: &mut impl FnMut(&mut Scan, Entry<'_>) -> io::Result<()>,
    ) -> io::Result<()> {
        let directory = open_directory(path)?;
        self.walk(&directory, path, 0, visit);
        Ok(())
    }

    fn walk(
        &mut self,
        directory: &OwnedFd,
        path: &Path,
        depth: usize,
        visit: &mut impl FnMut(&mut Scan, Entry<'_>) -> io::Result<()>,
    ) {
        if depth >= 128 {
            self.scan
                .partial(io::Error::other("audit directory depth exceeded"));
            return;
        }
        let entries = match fs::Dir::read_from(directory) {
            Ok(entries) => entries,
            Err(error) => {
                self.scan.partial(error.into());
                return;
            }
        };
        for item in entries {
            if Instant::now() >= self.deadline {
                self.scan.partial(io::ErrorKind::TimedOut.into());
                return;
            }
            let result = (|| {
                let item = item?;
                let name = item.file_name();
                if matches!(name.to_bytes(), b"." | b"..") {
                    return Ok(());
                }
                let child = path.join(OsStr::from_bytes(name.to_bytes()));
                if self.exclude.contains(&child.as_path()) {
                    return Ok(());
                }
                if !matches!(
                    item.file_type(),
                    FileType::Directory | FileType::RegularFile | FileType::Unknown
                ) {
                    return Ok(());
                }
                let stat = fs::statat(directory, name, AtFlags::SYMLINK_NOFOLLOW)?;
                match FileType::from_raw_mode(stat.st_mode) {
                    FileType::Directory => {
                        let next = fs::openat(directory, name, DIRECTORY, Mode::empty())?;
                        self.walk(&next, &child, depth + 1, visit);
                    }
                    FileType::RegularFile => visit(
                        &mut self.scan,
                        Entry {
                            parent: directory,
                            name,
                            path: &child,
                            stat,
                        },
                    )?,
                    _ => (),
                }
                Ok(())
            })();
            if let Err(error) = result {
                let error: io::Error = error;
                if error.kind() != io::ErrorKind::NotFound {
                    self.scan.partial(error);
                }
            }
        }
    }
}

pub(super) fn new_executables(root: &Path, now: u64) -> Scan {
    let excluded = [
        root,
        Path::new("/dev"),
        Path::new("/proc"),
        Path::new("/sys"),
        // The macOS data volume also appears through its normal paths.
        Path::new("/System/Volumes/Data"),
    ];
    scan_new_executables(Path::new("/"), &excluded, now)
}

fn scan_new_executables(start: &Path, exclude: &[&Path], now: u64) -> Scan {
    let mut walker = Walker::new(exclude);
    let uid = geteuid().as_raw();
    if let Err(error) = walker.root(start, &mut |scan, entry| {
        if entry.stat.st_uid != uid || entry.stat.st_mode & 0o111 == 0 {
            return Ok(());
        }
        let mut file = open_regular(&entry)?;
        if !is_binary(&mut file)? {
            return Ok(());
        }
        let created = file
            .metadata()?
            .created()?
            .duration_since(UNIX_EPOCH)
            .map_err(io::Error::other)?
            .as_secs();
        if (now.saturating_sub(DAY)..=now).contains(&created) {
            scan.finding(
                "A1",
                "new_executable",
                entry.path,
                created,
                false,
                tool_name(entry.path),
            );
        }
        Ok(())
    }) {
        walker.scan.rule = Rule::failed(super::audit::error_code(&error));
    }
    walker.scan
}

fn open_regular(entry: &Entry<'_>) -> io::Result<File> {
    let file = fs::openat(entry.parent, entry.name, REGULAR, Mode::empty())?;
    let stat = fs::fstat(&file)?;
    if FileType::from_raw_mode(stat.st_mode) != FileType::RegularFile
        || !same_file(&stat, &entry.stat)
    {
        return Err(io::ErrorKind::NotFound.into());
    }
    Ok(File::from(file))
}

fn same_file(current: &Stat, original: &Stat) -> bool {
    current.st_dev == original.st_dev
        && current.st_ino == original.st_ino
        && current.st_uid == original.st_uid
}

fn same_contents(current: &Stat, original: &Stat) -> bool {
    current.st_size == original.st_size
        && current.st_mtime == original.st_mtime
        && current.st_mtime_nsec == original.st_mtime_nsec
        && current.st_ctime == original.st_ctime
        && current.st_ctime_nsec == original.st_ctime_nsec
}

fn is_binary(file: &mut File) -> io::Result<bool> {
    let mut header = [0; 32];
    if !read_header(file, &mut header)? {
        return Ok(false);
    }
    let magic = u32::from_be_bytes(header[..4].try_into().unwrap());
    match magic {
        0x7f454c46 => {
            // ELF executable or position-independent executable with an entry point.
            let entry_size = match header[4] {
                1 => 4,
                2 => 8,
                _ => return Ok(false),
            };
            let has_entry = header[24..24 + entry_size].iter().any(|byte| *byte != 0);
            Ok(match (header[5], header[16], header[17]) {
                (1, 2, 0) | (2, 0, 2) => true,
                (1, 3, 0) | (2, 0, 3) => has_entry,
                _ => false,
            })
        }
        0xcafebabe | 0xcafebabf | 0xbebafeca | 0xbfbafeca => {
            let little_endian = matches!(magic, 0xbebafeca | 0xbfbafeca);
            let number = if little_endian {
                u32::from_le_bytes
            } else {
                u32::from_be_bytes
            };
            let arches = number(header[4..8].try_into().unwrap());
            // A Java class shares the 32-bit fat magic. Validate the first slice's
            // header instead of treating the magic and architecture count as sufficient.
            if !(1..=64).contains(&arches) {
                return Ok(false);
            }
            let offset = if matches!(magic, 0xcafebabf | 0xbfbafeca) {
                let bytes = header[16..24].try_into().unwrap();
                if little_endian {
                    u64::from_le_bytes(bytes)
                } else {
                    u64::from_be_bytes(bytes)
                }
            } else {
                u64::from(number(header[16..20].try_into().unwrap()))
            };
            if offset >= file.metadata()?.len() {
                return Ok(false);
            }
            file.seek(SeekFrom::Start(offset))?;
            Ok(read_header(file, &mut header)? && mach_executable(&header))
        }
        _ => Ok(mach_executable(&header)),
    }
}

fn read_header(file: &mut File, header: &mut [u8]) -> io::Result<bool> {
    match file.read_exact(header) {
        Ok(()) => Ok(true),
        Err(error) if error.kind() == io::ErrorKind::UnexpectedEof => Ok(false),
        Err(error) => Err(error),
    }
}

fn mach_executable(header: &[u8; 32]) -> bool {
    let magic = u32::from_be_bytes(header[..4].try_into().unwrap());
    match magic {
        0xfeedface | 0xfeedfacf => header[12..16] == [0, 0, 0, 2],
        0xcefaedfe | 0xcffaedfe => header[12..16] == [2, 0, 0, 0],
        _ => false,
    }
}

fn tool_name(path: &Path) -> String {
    path.file_name()
        .and_then(OsStr::to_str)
        .filter(|name| {
            !name.is_empty()
                && name.len() <= 128
                && name
                    .bytes()
                    .all(|byte| byte.is_ascii_alphanumeric() || b"._-".contains(&byte))
        })
        .unwrap_or_default()
        .to_owned()
}

pub(super) fn stale_temp(
    root: &Path,
    now: u64,
    cleanup: bool,
    before_delete: impl FnMut(&Finding) -> io::Result<()>,
) -> Scan {
    // zeo-lint: allow L2 the A2 audit inspects the system temporary directories
    let mut candidates = vec![PathBuf::from("/tmp"), PathBuf::from("/private/tmp")];
    let mut discovery_error = None;
    #[cfg(target_os = "macos")]
    {
        match mac_user_temp() {
            Ok(path) => candidates.push(path),
            Err(error) => discovery_error = Some(error),
        }
    }
    // Only macOS adds a candidate or a discovery error above; elsewhere both stay mutable but
    // untouched, so borrow them once to keep Linux Clippy's unused_mut quiet.
    #[cfg(not(target_os = "macos"))]
    let _ = (&mut candidates, &mut discovery_error);
    let mut starts = std::collections::BTreeSet::new();
    for candidate in candidates {
        match candidate.canonicalize() {
            Ok(path) if !path.starts_with(root) => {
                starts.insert(path);
            }
            Ok(_) => (),
            Err(error) if error.kind() == io::ErrorKind::NotFound => (),
            Err(error) => {
                discovery_error.get_or_insert(error);
            }
        }
    }
    let mut scan = scan_stale(&starts, &[root], now, cleanup, before_delete);
    if let Some(error) = discovery_error {
        scan.partial(error);
    }
    scan
}

#[cfg(target_os = "macos")]
fn mac_user_temp() -> io::Result<PathBuf> {
    let output = std::process::Command::new("/usr/bin/getconf")
        .arg("DARWIN_USER_TEMP_DIR")
        .output()?;
    let path = Path::new(OsStr::from_bytes(
        output.stdout.strip_suffix(b"\n").unwrap_or(&output.stdout),
    ));
    // zeo-lint: allow L2 the A2 audit checks the account temporary directory it reads
    if !output.status.success() || !path.starts_with("/var/folders") {
        return Err(io::Error::other(
            "could not identify the current account's temporary directory",
        ));
    }
    // Scan the account-specific directory (T, C and any other account-owned leftovers).
    path.parent()
        .map(Path::to_path_buf)
        .ok_or_else(|| io::Error::other("temporary directory has no parent"))
}

fn scan_stale(
    starts: &std::collections::BTreeSet<PathBuf>,
    exclude: &[&Path],
    now: u64,
    cleanup: bool,
    mut before_delete: impl FnMut(&Finding) -> io::Result<()>,
) -> Scan {
    let mut walker = Walker::new(exclude);
    let uid = geteuid().as_raw();
    for start in starts {
        if let Err(error) = walker.root(start, &mut |scan, entry| {
            let since = u64::try_from(entry.stat.st_mtime).unwrap_or_default();
            if entry.stat.st_uid != uid || now.saturating_sub(since) <= HOUR {
                return Ok(());
            }
            scan.finding(
                "A2",
                "stale_temp",
                entry.path,
                since,
                false,
                tool_name(entry.path),
            );
            if cleanup {
                // Publish an alert before deleting its only source. Unreportable paths are retained.
                if let Some(finding) = scan
                    .findings
                    .last_mut()
                    .filter(|last| Path::new(&last.path) == entry.path)
                {
                    match before_delete(finding).and_then(|()| remove_stale(&entry, uid)) {
                        Ok(removed) => finding.deleted = removed,
                        Err(error) => scan.partial(error),
                    }
                }
            }
            Ok(())
        }) {
            walker.scan.partial(error);
        }
    }
    walker.scan
}

fn remove_stale(entry: &Entry<'_>, uid: u32) -> io::Result<bool> {
    let parent = fs::fstat(entry.parent)?;
    let mode = parent.st_mode;
    let private_owner = (parent.st_uid == uid || parent.st_uid == 0) && mode & 0o022 == 0;
    let sticky_owner = (parent.st_uid == uid || parent.st_uid == 0) && mode & 0o1000 != 0;
    if !private_owner && !sticky_owner {
        return Err(io::ErrorKind::PermissionDenied.into());
    }
    let current = fs::statat(entry.parent, entry.name, AtFlags::SYMLINK_NOFOLLOW)?;
    if FileType::from_raw_mode(current.st_mode) != FileType::RegularFile
        || !same_file(&current, &entry.stat)
        || !same_contents(&current, &entry.stat)
    {
        return Ok(false);
    }
    fs::unlinkat(entry.parent, entry.name, AtFlags::empty())?;
    Ok(true)
}

#[derive(Deserialize)]
pub(super) struct Manifest {
    pub(super) signed_sha256: String,
    /// Checked on macOS only. On Linux the verified `zeo-release` signer replaces it
    /// (Runtime SOW 750 rev 85).
    #[serde(default)]
    pub(super) team_id: Option<String>,
}

impl Manifest {
    pub(super) fn team_ok(&self) -> bool {
        !cfg!(target_os = "macos") || self.team_id.as_deref() == Some(TEAM_ID)
    }
}

pub(super) fn installed_binaries(root: &Path) -> Scan {
    let bin = root.join("bin");
    let mut walker = Walker::new(&[]);
    if let Err(error) = walker.root(&bin, &mut |scan, entry| {
        if entry.name.to_bytes() == b"MANIFEST.json" {
            return Ok(());
        }
        let mut file = open_regular(&entry)?;
        if !is_binary(&mut file)? {
            return Ok(());
        }
        let tool = entry
            .path
            .strip_prefix(&bin)
            .ok()
            .and_then(|path| {
                path.components()
                    .next()
                    .map(|part| tool_name(Path::new(part.as_os_str())))
            })
            .unwrap_or_default();
        let since = u64::try_from(entry.stat.st_mtime).unwrap_or_default();
        let mut finding = |code| scan.finding("A3", code, entry.path, since, false, tool.clone());
        let manifest = match read_manifest(&bin, &entry) {
            Ok(Some(manifest)) => Some(manifest),
            Ok(None) => {
                finding("no_manifest");
                None
            }
            Err(error) if error.kind() == io::ErrorKind::InvalidData => {
                finding("manifest_mismatch");
                None
            }
            Err(error) => return Err(error),
        };
        if let Some(manifest) = manifest {
            file.seek(SeekFrom::Start(0))?;
            let mut digest = Sha256::new();
            io::copy(&mut file, &mut digest)?;
            let hash = format!("{:x}", digest.finalize());
            if !manifest.team_ok() || !hash.eq_ignore_ascii_case(&manifest.signed_sha256) {
                finding("manifest_mismatch");
            }
        }
        let signature = signature_finding(entry.path);
        // codesign takes a path. Confirm it still names the file whose contents we hashed.
        let current = fs::statat(fs::CWD, entry.path, AtFlags::SYMLINK_NOFOLLOW)
            .map_err(io::Error::from)
            .map_err(|error| {
                if error.kind() == io::ErrorKind::NotFound {
                    io::Error::other("installed executable changed during audit")
                } else {
                    error
                }
            })?;
        if !same_file(&current, &entry.stat) || !same_contents(&current, &entry.stat) {
            return Err(io::Error::other(
                "installed executable changed during audit",
            ));
        }
        if let Some(code) = signature? {
            finding(code);
        }
        Ok(())
    }) {
        walker.scan.rule = Rule::failed(super::audit::error_code(&error));
    }
    walker.scan
}

fn read_manifest(bin: &Path, entry: &Entry<'_>) -> io::Result<Option<Manifest>> {
    // Releases currently prescribe bin/<tool>/<version>/<binary>.
    if entry
        .path
        .strip_prefix(bin)
        .is_ok_and(|path| path.components().count() != 3)
    {
        return Ok(None);
    }
    let file = match fs::openat(entry.parent, "MANIFEST.json", REGULAR, Mode::empty()) {
        Ok(file) => file,
        Err(rustix::io::Errno::NOENT) => return Ok(None),
        Err(rustix::io::Errno::LOOP) => return Err(io::ErrorKind::InvalidData.into()),
        Err(error) => return Err(error.into()),
    };
    const MAX_MANIFEST: u64 = 64 * 1024;
    let stat = fs::fstat(&file)?;
    if FileType::from_raw_mode(stat.st_mode) != FileType::RegularFile {
        return Err(io::ErrorKind::InvalidData.into());
    }
    let mut bytes = Vec::new();
    File::from(file)
        .take(MAX_MANIFEST + 1)
        .read_to_end(&mut bytes)?;
    if bytes.len() as u64 > MAX_MANIFEST {
        return Err(io::ErrorKind::InvalidData.into());
    }
    serde_json::from_slice(&bytes)
        .map(Some)
        .map_err(|error| io::Error::new(io::ErrorKind::InvalidData, error))
}

#[cfg(target_os = "macos")]
pub(super) fn signature_finding(path: &Path) -> io::Result<Option<&'static str>> {
    use std::process::{Command, Stdio};
    // Apple TN3127 documents the certificate extensions for Developer ID Application. The leading
    // "=" makes -R read a requirement string; without it codesign reads a file path and fails.
    const DEVELOPER_ID: &str = "=anchor apple generic and certificate 1[field.1.2.840.113635.100.6.2.6] exists and certificate leaf[field.1.2.840.113635.100.6.1.13] exists";
    let verified = Command::new("/usr/bin/codesign")
        .args(["--verify", "--strict", "-R", DEVELOPER_ID])
        .arg(path)
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status()?;
    if !verified.success() {
        return Ok(Some("unsigned"));
    }
    let info = Command::new("/usr/bin/codesign")
        .args(["--display", "--verbose=4"])
        .arg(path)
        .output()?;
    if !info.status.success() {
        return Err(io::Error::other(
            "codesign could not read signature metadata",
        ));
    }
    let team = String::from_utf8_lossy(&info.stderr);
    Ok(
        match team
            .lines()
            .find_map(|line| line.strip_prefix("TeamIdentifier="))
        {
            Some(TEAM_ID) => None,
            None | Some("not set") => Some("unsigned"),
            Some(_) => Some("other_team"),
        },
    )
}

/// Root-owned trust anchor for Linux release signatures (Runtime SOW 750 rev 85).
#[cfg_attr(target_os = "macos", allow(dead_code))]
const RELEASE_ANCHOR: &str = "/etc/zeo/allowed_signers";
const RELEASE_PRINCIPAL: &str = "zeo-release";

#[cfg(not(target_os = "macos"))]
pub(super) fn signature_finding(path: &Path) -> io::Result<Option<&'static str>> {
    release_signature(path, Path::new(RELEASE_ANCHOR), 0)
}

/// Verifies `MANIFEST.json.sig` beside `binary` over its `MANIFEST.json` with OpenSSH, principal
/// and namespace `zeo-release`, trusting only `anchor`. The anchor and its directory must be real,
/// owned by `owner` and not group or world writable; an absent anchor means verification is not
/// available yet (`Unsupported`), so the install refuses and A3 reports partial.
#[cfg_attr(target_os = "macos", allow(dead_code))]
pub(super) fn release_signature(
    binary: &Path,
    anchor: &Path,
    owner: u32,
) -> io::Result<Option<&'static str>> {
    use std::process::{Command, Stdio};
    let anchor_dir = anchor.parent().unwrap_or(Path::new("/"));
    for (path, file) in [(anchor_dir, false), (anchor, true)] {
        let stat = match fs::statat(fs::CWD, path, AtFlags::SYMLINK_NOFOLLOW) {
            Ok(stat) => stat,
            Err(rustix::io::Errno::NOENT) => {
                return Err(io::Error::new(
                    io::ErrorKind::Unsupported,
                    format!("release trust anchor {} is not installed", anchor.display()),
                ))
            }
            Err(error) => return Err(error.into()),
        };
        let kind = FileType::from_raw_mode(stat.st_mode);
        let expected = if file {
            FileType::RegularFile
        } else {
            FileType::Directory
        };
        if kind != expected || stat.st_uid != owner || stat.st_mode & 0o022 != 0 {
            return Err(io::Error::new(
                io::ErrorKind::PermissionDenied,
                format!(
                    "release trust anchor {} must be a non-symlink owned by uid {owner} and not group or world writable",
                    path.display()
                ),
            ));
        }
    }
    let dir = binary.parent().unwrap_or(Path::new("."));
    let signature = dir.join("MANIFEST.json.sig");
    if std::fs::symlink_metadata(&signature).is_err() {
        return Ok(Some("unsigned"));
    }
    let manifest = File::open(dir.join("MANIFEST.json"))?;
    let verified = Command::new("/usr/bin/ssh-keygen")
        .args(["-Y", "verify", "-f"])
        .arg(anchor)
        .args(["-I", RELEASE_PRINCIPAL, "-n", RELEASE_PRINCIPAL, "-s"])
        .arg(&signature)
        .stdin(manifest)
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status()?;
    Ok((!verified.success()).then_some("other_team"))
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::{collections::BTreeSet, fs, os::unix::fs::PermissionsExt, time::SystemTime};

    #[test]
    fn recent_executables_and_installed_manifest_findings() {
        let fixture = crate::audit::Fixture::new();
        let outside = fixture.0.join("outside");
        let root = outside.join("zeo");
        let version = root.join("bin/helper/v1");
        fs::create_dir_all(&version).unwrap();

        let mut elf = [0; 32];
        elf[..6].copy_from_slice(b"\x7fELF\x02\x01");
        elf[16] = 2;
        for path in [outside.join("helper"), version.join("helper")] {
            fs::write(&path, elf).unwrap();
            fs::set_permissions(&path, fs::Permissions::from_mode(0o700)).unwrap();
        }
        fs::write(outside.join("ordinary"), "plain file").unwrap();
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_secs();
        let a1 = scan_new_executables(&outside, &[&root], now);
        assert_eq!(a1.rule.status, "ran");
        assert_eq!(a1.rule.count, 1);
        assert_eq!(Path::new(&a1.findings[0].path), outside.join("helper"));

        assert!(installed_binaries(&root)
            .findings
            .iter()
            .any(|f| f.code == "no_manifest"));
        let manifest = version.join("MANIFEST.json");
        fs::write(
            &manifest,
            format!(r#"{{"signed_sha256":"wrong","team_id":"{TEAM_ID}"}}"#),
        )
        .unwrap();
        assert!(installed_binaries(&root)
            .findings
            .iter()
            .any(|f| f.code == "manifest_mismatch"));
        let digest = format!("{:x}", Sha256::digest(elf));
        fs::write(
            manifest,
            format!(r#"{{"signed_sha256":"{digest}","team_id":"{TEAM_ID}"}}"#),
        )
        .unwrap();
        let a3 = installed_binaries(&root);
        assert!(!a3
            .findings
            .iter()
            .any(|f| f.code == "manifest_mismatch" || f.code == "no_manifest"));
        #[cfg(target_os = "macos")]
        assert!(a3.findings.iter().any(|f| f.code == "unsigned"));
        #[cfg(not(target_os = "macos"))]
        assert_eq!(a3.rule.status, "partial");
    }

    #[test]
    fn stale_cleanup_needs_successful_alert_and_does_not_follow_symlinks() {
        let fixture = crate::audit::Fixture::new();
        let temp = fixture.0.join("temp");
        fs::create_dir(&temp).unwrap();
        let stale = temp.join("helper");
        let fresh = temp.join("fresh");
        fs::write(&stale, "stale").unwrap();
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_secs()
            + HOUR
            + 2;
        let fresh_file = File::create(&fresh).unwrap();
        fresh_file
            .set_modified(UNIX_EPOCH + Duration::from_secs(now))
            .unwrap();
        let external = fixture.0.join("external");
        fs::write(&external, "outside").unwrap();
        std::os::unix::fs::symlink(&external, temp.join("symlink")).unwrap();
        let starts = BTreeSet::from([temp]);

        let preview = scan_stale(&starts, &[], now, false, |_| panic!("unexpected alert"));
        assert_eq!(preview.rule.count, 1);
        assert!(!preview.findings[0].deleted);
        let failed = scan_stale(&starts, &[], now, true, |_| {
            Err(io::Error::other("mail unavailable"))
        });
        assert_eq!(failed.rule.status, "partial");
        assert!(!failed.findings[0].deleted);
        assert!(stale.exists());

        let cleaned = scan_stale(&starts, &[], now, true, |_| Ok(()));
        assert_eq!(cleaned.rule.count, 1);
        assert!(cleaned.findings[0].deleted);
        assert!(!stale.exists());
        assert!(fresh.exists() && external.exists());
    }

    #[test]
    fn stale_cleanup_spares_zeo_root_directories_and_unsafe_parents() {
        let fixture = crate::audit::Fixture::new();
        let temp = fixture.0.join("temp");
        let root = temp.join("zeo");
        let nested = temp.join("job/output");
        let shared = temp.join("shared-open");
        let sticky = temp.join("shared-sticky");
        for dir in [&root, &nested, &shared, &sticky] {
            fs::create_dir_all(dir).unwrap();
        }
        fs::set_permissions(&shared, fs::Permissions::from_mode(0o777)).unwrap();
        fs::set_permissions(&sticky, fs::Permissions::from_mode(0o1777)).unwrap();
        let inside_root = root.join("state");
        let nested_file = nested.join("log");
        let open_file = shared.join("x");
        let sticky_file = sticky.join("y");
        for file in [&inside_root, &nested_file, &open_file, &sticky_file] {
            fs::write(file, "stale").unwrap();
        }
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_secs()
            + HOUR
            + 2;
        let starts = BTreeSet::from([temp.clone()]);

        let cleaned = scan_stale(&starts, &[&root], now, true, |_| Ok(()));
        let deleted: BTreeSet<_> = cleaned
            .findings
            .iter()
            .filter(|finding| finding.deleted)
            .map(|finding| PathBuf::from(&finding.path))
            .collect();
        // ZEO_ROOT is never scanned; a world-writable parent without the sticky bit is refused.
        assert!(inside_root.exists());
        assert!(!cleaned
            .findings
            .iter()
            .any(|finding| Path::new(&finding.path).starts_with(&root)));
        assert!(open_file.exists());
        assert!(!deleted.contains(&open_file));
        assert_eq!(cleaned.rule.status, "partial");
        // Owned regular files in private or sticky parents are removed; directories stay.
        assert!(!nested_file.exists() && deleted.contains(&nested_file));
        assert!(!sticky_file.exists() && deleted.contains(&sticky_file));
        assert!(nested.is_dir() && sticky.is_dir() && shared.is_dir());
        fs::set_permissions(&shared, fs::Permissions::from_mode(0o700)).unwrap();
    }

    /// Set ZEO_TEST_DEVELOPER_ID_BINARY to a binary signed by the approved team to check the
    /// positive path; Apple's own /bin/ls must never pass as Developer ID.
    #[cfg(target_os = "macos")]
    #[test]
    fn developer_id_requirement_parses_and_separates_teams() {
        assert_eq!(
            signature_finding(Path::new("/bin/ls")).unwrap(),
            Some("unsigned")
        );
        if let Some(signed) = std::env::var_os("ZEO_TEST_DEVELOPER_ID_BINARY") {
            assert_eq!(signature_finding(Path::new(&signed)).unwrap(), None);
        }
    }

    fn ssh_keygen(args: &[&str], dir: &Path) {
        let status = std::process::Command::new("/usr/bin/ssh-keygen")
            .args(args)
            .current_dir(dir)
            .stdout(std::process::Stdio::null())
            .stderr(std::process::Stdio::null())
            .status()
            .unwrap();
        assert!(status.success(), "ssh-keygen {args:?}");
    }

    /// Linux release signatures, checked with a disposable key on any Unix host.
    #[test]
    fn release_signature_trusts_only_a_safe_anchor_and_the_zeo_release_key() {
        use std::os::unix::fs::symlink;
        let fixture = crate::audit::Fixture::new();
        let dir = &fixture.0;
        let me = rustix::process::getuid().as_raw();
        ssh_keygen(
            &["-q", "-t", "ed25519", "-N", "", "-C", "", "-f", "key"],
            dir,
        );
        ssh_keygen(
            &["-q", "-t", "ed25519", "-N", "", "-C", "", "-f", "other"],
            dir,
        );
        let public = fs::read_to_string(dir.join("key.pub")).unwrap();
        let etc = dir.join("etc");
        fs::create_dir(&etc).unwrap();
        fs::set_permissions(&etc, fs::Permissions::from_mode(0o755)).unwrap();
        let anchor = etc.join("allowed_signers");
        fs::write(
            &anchor,
            format!("zeo-release namespaces=\"zeo-release\",valid-after=\"20261201\" {public}"),
        )
        .unwrap();
        fs::set_permissions(&anchor, fs::Permissions::from_mode(0o644)).unwrap();
        let release = dir.join("release");
        fs::create_dir(&release).unwrap();
        let binary = release.join("tool");
        fs::write(&binary, b"\x7fELF").unwrap();
        let manifest = release.join("MANIFEST.json");
        let sig = release.join("MANIFEST.json.sig");
        let sign = |key: &str, namespace: &str| {
            let _ = fs::remove_file(&sig);
            ssh_keygen(
                &[
                    "-Y",
                    "sign",
                    "-f",
                    key,
                    "-n",
                    namespace,
                    manifest.to_str().unwrap(),
                ],
                dir,
            );
        };
        let check = |anchor: &Path, owner| release_signature(&binary, anchor, owner);

        fs::write(&manifest, br#"{"signed_sha256":"00"}"#).unwrap();
        assert_eq!(check(&anchor, me).unwrap(), Some("unsigned"));
        sign("key", "zeo-release");
        assert_eq!(check(&anchor, me).unwrap(), None);

        fs::write(&manifest, br#"{"signed_sha256":"01"}"#).unwrap();
        assert_eq!(check(&anchor, me).unwrap(), Some("other_team"), "tampered");
        sign("other", "zeo-release");
        assert_eq!(check(&anchor, me).unwrap(), Some("other_team"), "other key");
        sign("key", "file");
        assert_eq!(check(&anchor, me).unwrap(), Some("other_team"), "namespace");
        sign("key", "zeo-release");
        assert_eq!(check(&anchor, me).unwrap(), None);

        let kind = |anchor: &Path, owner| check(anchor, owner).unwrap_err().kind();
        assert_eq!(kind(&etc.join("absent"), me), io::ErrorKind::Unsupported);
        assert_eq!(kind(&anchor, me + 1), io::ErrorKind::PermissionDenied);
        fs::set_permissions(&anchor, fs::Permissions::from_mode(0o664)).unwrap();
        assert_eq!(kind(&anchor, me), io::ErrorKind::PermissionDenied);
        fs::set_permissions(&anchor, fs::Permissions::from_mode(0o644)).unwrap();
        fs::set_permissions(&etc, fs::Permissions::from_mode(0o777)).unwrap();
        assert_eq!(kind(&anchor, me), io::ErrorKind::PermissionDenied);
        fs::set_permissions(&etc, fs::Permissions::from_mode(0o755)).unwrap();
        let link = etc.join("linked");
        symlink(&anchor, &link).unwrap();
        assert_eq!(kind(&link, me), io::ErrorKind::PermissionDenied);
    }
}
