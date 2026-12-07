use std::{
    io,
    os::fd::{AsFd, OwnedFd},
    path::{Path, PathBuf},
};

use crate::directories::{ensure_directory, open_directory};
use zeo_paths::{CACHE_DIRS, ROOT_DIRS};

pub(super) fn init() -> io::Result<PathBuf> {
    let root = zeo_paths::configured_root()?;
    let parent = root.parent().expect("configured root has a parent");
    let name = root.file_name().expect("configured root has a file name");
    let parent_fd = open_directory(parent).map_err(|error| at_path(parent, error))?;
    let root_fd = ensure_at(&parent_fd, Path::new(name), &root)?;
    for name in ROOT_DIRS {
        let directory = root.join(name);
        let fd = ensure_at(&root_fd, Path::new(name), &directory)?;
        if *name == "cache" {
            for cache in CACHE_DIRS {
                ensure_at(&fd, Path::new(cache), &directory.join(cache))?;
            }
        }
    }
    // The audit requires the canonical spelling, including on case-insensitive volumes.
    if let Some(path) = zeo_paths::audit_layout(&root)?.missing.first() {
        return Err(at_path(
            path,
            io::Error::new(io::ErrorKind::NotFound, "missing required directory"),
        ));
    }
    Ok(root)
}

fn ensure_at(parent: impl AsFd, name: &Path, path: &Path) -> io::Result<OwnedFd> {
    ensure_directory(parent, name).map_err(|error| at_path(path, error))
}

fn at_path(path: &Path, error: io::Error) -> io::Error {
    io::Error::new(error.kind(), format!("{}: {error}", path.display()))
}
