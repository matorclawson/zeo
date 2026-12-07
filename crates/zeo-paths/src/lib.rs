use std::{
    collections::BTreeSet,
    env, fs, io,
    path::{Component, Path, PathBuf},
};

pub const ROOT_DIRS: &[&str] = &[
    "bin", "cache", "tmp", "work", "jobs", "config", "state", "logs",
];
pub const CACHE_DIRS: &[&str] = &["go-build", "go-mod", "cargo-target", "npm"];

pub fn configured_root() -> io::Result<PathBuf> {
    let root = env::var_os("ZEO_ROOT")
        .map(PathBuf::from)
        .ok_or_else(|| io::Error::new(io::ErrorKind::InvalidInput, "set ZEO_ROOT"))?;
    if !root.is_absolute()
        || root.parent().is_none()
        || root.components().any(|part| part == Component::ParentDir)
    {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            "ZEO_ROOT must be an absolute path below the filesystem root without parent traversal",
        ));
    }
    Ok(root)
}

/// `ZEO_ROOT/tmp`, the only place for scratch files (L2, L3). It must already exist as a real
/// directory; `zeo host init` creates it.
pub fn scratch_dir() -> io::Result<PathBuf> {
    let dir = configured_root()?.join("tmp");
    let metadata = fs::symlink_metadata(&dir)?;
    if !metadata.is_dir() {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            "ZEO_ROOT/tmp must be a directory, not a symbolic link or file",
        ));
    }
    Ok(dir)
}

/// Creates a new, empty scratch directory `ZEO_ROOT/tmp/<prefix>.<unique>` with mode 0700.
/// Callers remove it when they finish.
pub fn create_scratch(prefix: &str) -> io::Result<PathBuf> {
    create_scratch_in(&configured_root()?, prefix)
}

/// Like [`create_scratch`], under an explicit root's `tmp`, for callers that already resolved it.
pub fn create_scratch_in(root: &Path, prefix: &str) -> io::Result<PathBuf> {
    use std::os::unix::fs::DirBuilderExt;
    use std::time::{SystemTime, UNIX_EPOCH};

    if prefix.is_empty()
        || prefix.len() > 100
        || !prefix
            .bytes()
            .all(|byte| byte.is_ascii_alphanumeric() || matches!(byte, b'-' | b'_' | b'.'))
        || prefix.starts_with('.')
    {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            "scratch prefix must be 1-100 characters of letters, digits, '-', '_' or '.'",
        ));
    }
    let parent = root.join("tmp");
    if !fs::symlink_metadata(&parent)?.is_dir() {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            "ZEO_ROOT/tmp must be a directory, not a symbolic link or file",
        ));
    }
    let nanos = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map_or(0, |elapsed| elapsed.subsec_nanos());
    for attempt in 0..64u32 {
        let unique = format!("{:x}{:08x}{attempt:02x}", std::process::id(), nanos);
        let path = parent.join(format!("{prefix}.{unique}"));
        match fs::DirBuilder::new().mode(0o700).create(&path) {
            Ok(()) => return Ok(path),
            Err(error) if error.kind() == io::ErrorKind::AlreadyExists => continue,
            Err(error) => return Err(error),
        }
    }
    Err(io::Error::new(
        io::ErrorKind::AlreadyExists,
        "could not create a unique scratch directory",
    ))
}

#[derive(Debug, Default)]
pub struct LayoutFindings {
    pub missing: BTreeSet<PathBuf>,
    pub unexpected: BTreeSet<PathBuf>,
}

pub fn audit_layout(root: &Path) -> io::Result<LayoutFindings> {
    let canonical = fs::canonicalize(root)?;
    if canonical != root {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            "ZEO_ROOT must resolve to itself without symbolic links",
        ));
    }

    let mut findings = LayoutFindings::default();
    let root_dirs = check_dirs(root, ROOT_DIRS, &mut findings)?;
    let cache = root.join("cache");
    if root_dirs.contains(&cache) {
        check_dirs(&cache, CACHE_DIRS, &mut findings)?;
    }
    Ok(findings)
}

fn check_dirs(
    parent: &Path,
    expected: &[&str],
    findings: &mut LayoutFindings,
) -> io::Result<BTreeSet<PathBuf>> {
    let mut found = BTreeSet::new();
    for entry in fs::read_dir(parent)? {
        let entry = entry?;
        let file_type = entry.file_type()?;
        let path = entry.path();
        let expected = expected.iter().any(|name| entry.file_name() == *name);
        if expected && file_type.is_dir() {
            found.insert(path);
        } else if expected || file_type.is_dir() || file_type.is_symlink() {
            findings.unexpected.insert(path);
        }
    }
    for name in expected {
        let path = parent.join(name);
        if !found.contains(&path) {
            findings.missing.insert(path);
        }
    }
    Ok(found)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn scratch_rejects_bad_prefixes() {
        for prefix in ["", "../x", "a/b", ".hidden", &"x".repeat(101)] {
            assert_eq!(
                create_scratch(prefix).unwrap_err().kind(),
                io::ErrorKind::InvalidInput,
                "{prefix}"
            );
        }
    }
}
