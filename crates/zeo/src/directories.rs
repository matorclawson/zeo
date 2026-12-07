use std::{
    io,
    os::fd::{AsFd, OwnedFd},
    path::{Component, Path},
};

use rustix::{
    fs::{self, Mode, OFlags, CWD},
    io::Errno,
};

pub(super) const DIRECTORY: OFlags = OFlags::RDONLY
    .union(OFlags::DIRECTORY)
    .union(OFlags::NOFOLLOW)
    .union(OFlags::CLOEXEC);

pub(super) fn open_directory(path: &Path) -> io::Result<OwnedFd> {
    // Walk from the filesystem root without following links, including in ancestors.
    let mut directory = fs::openat(CWD, "/", DIRECTORY, Mode::empty())?;
    for component in path.components() {
        if let Component::Normal(name) = component {
            directory = fs::openat(&directory, name, DIRECTORY, Mode::empty())?;
        }
    }
    Ok(directory)
}

pub(super) fn ensure_directory(parent: impl AsFd, name: &Path) -> io::Result<OwnedFd> {
    match fs::openat(&parent, name, DIRECTORY, Mode::empty()) {
        Ok(directory) => Ok(directory),
        Err(Errno::NOENT) => {
            match fs::mkdirat(&parent, name, Mode::from_raw_mode(0o755)) {
                Ok(()) | Err(Errno::EXIST) => {}
                Err(error) => return Err(error.into()),
            }
            Ok(fs::openat(&parent, name, DIRECTORY, Mode::empty())?)
        }
        Err(error) => Err(error.into()),
    }
}
