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
