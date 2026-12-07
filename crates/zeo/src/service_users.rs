//! Service users under ZEO_ROOT (`zeo host init --service-user ACCOUNT[=FOLDER]`).
//!
//! A launchd or systemd service runs as its own account, for example `_zs-zeocouncil`, and
//! must reach `$ZEO_ROOT/logs/<folder>` (the folder defaults to the account name) although the root is private to the owning account. Init
//! grants the account search on the root and on `logs`, and full write with inheritance on
//! `logs/<name>`, through ACLs (`chmod +a` on macOS, `setfacl` on Linux). Files the service
//! writes there are owned by the service. Making the folder itself owned by the service would need
//! root, which init does not use.
//!
//! The grant is only safe when no ancestor of the root can be renamed by others, so it is
//! refused while an ancestor is group- or world-writable without the sticky bit. Init never
//! changes anything outside ZEO_ROOT (host-layout SOW 03); it names the command for the operator.

use std::{
    fs, io,
    os::unix::fs::PermissionsExt,
    path::{Path, PathBuf},
    process::Command,
};

/// Ancestors of `root` (excluding `/`) that others can write, with their permission bits.
pub(super) fn unsafe_ancestors(root: &Path) -> io::Result<Vec<(PathBuf, u32)>> {
    let mut found = Vec::new();
    for ancestor in root.ancestors().skip(1) {
        if ancestor.parent().is_none() {
            break;
        }
        let mode = fs::symlink_metadata(ancestor)?.permissions().mode();
        if mode & 0o022 != 0 && mode & 0o1000 == 0 {
            found.push((ancestor.to_path_buf(), mode & 0o7777));
        }
    }
    Ok(found)
}

pub(super) fn valid_name(name: &str) -> bool {
    let bytes = name.as_bytes();
    !bytes.is_empty()
        && bytes.len() <= 32
        && (bytes[0].is_ascii_alphanumeric() || bytes[0] == b'_')
        && bytes
            .iter()
            .all(|byte| byte.is_ascii_alphanumeric() || matches!(byte, b'_' | b'-' | b'.'))
}

fn account_exists(name: &str) -> io::Result<bool> {
    Ok(Command::new("/usr/bin/id")
        .args(["-u", name])
        .output()?
        .status
        .success())
}

fn run(program: &str, args: &[&str]) -> io::Result<()> {
    let output = Command::new(program).args(args).output()?;
    if output.status.success() {
        Ok(())
    } else {
        Err(io::Error::other(format!(
            "{program} {}: {}",
            args.join(" "),
            String::from_utf8_lossy(&output.stderr).trim()
        )))
    }
}

#[cfg(target_os = "macos")]
fn has_entry(path: &Path, entry: &str) -> io::Result<bool> {
    let output = Command::new("/bin/ls").arg("-led").arg(path).output()?;
    Ok(String::from_utf8_lossy(&output.stdout)
        .lines()
        .filter_map(|line| line.split_once(": "))
        .any(|(_, ace)| ace.trim() == entry))
}

#[cfg(target_os = "macos")]
fn grant_entry(path: &Path, entry: &str) -> io::Result<()> {
    if has_entry(path, entry)? {
        return Ok(());
    }
    run("/bin/chmod", &["+a", entry, &path.to_string_lossy()])
}

#[cfg(target_os = "macos")]
fn grant_paths(name: &str, root: &Path, logs: &Path, own: &Path) -> io::Result<()> {
    let search = format!("user:{name} allow search");
    grant_entry(root, &search)?;
    grant_entry(logs, &search)?;
    grant_entry(
        own,
        &format!(
            "user:{name} allow list,add_file,search,delete,add_subdirectory,delete_child,readattr,writeattr,readextattr,writeextattr,readsecurity,file_inherit,directory_inherit"
        ),
    )
}

#[cfg(not(target_os = "macos"))]
fn grant_paths(name: &str, root: &Path, logs: &Path, own: &Path) -> io::Result<()> {
    let search = format!("u:{name}:--x");
    run("setfacl", &["-m", &search, &root.to_string_lossy()])?;
    run("setfacl", &["-m", &search, &logs.to_string_lossy()])?;
    let write = format!("u:{name}:rwx");
    let own = own.to_string_lossy();
    run("setfacl", &["-m", &write, &own])?;
    run("setfacl", &["-d", "-m", &write, &own])
}

/// Grants `name` its log folder `logs/<folder>`. The caller has created the layout and checked
/// the ancestors.
pub(super) fn grant(root: &Path, name: &str, folder: &str) -> io::Result<PathBuf> {
    if !valid_name(name) || !valid_name(folder) {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            format!("invalid service user name: {name}"),
        ));
    }
    if !account_exists(name)? {
        return Err(io::Error::new(
            io::ErrorKind::NotFound,
            format!("no such account: {name}"),
        ));
    }
    let logs = root.join("logs");
    let own = logs.join(folder);
    match fs::symlink_metadata(&own) {
        Ok(metadata) if metadata.is_dir() => {}
        Ok(_) => {
            return Err(io::Error::new(
                io::ErrorKind::AlreadyExists,
                format!("{} exists and is not a directory", own.display()),
            ))
        }
        Err(error) if error.kind() == io::ErrorKind::NotFound => {
            fs::create_dir(&own)?;
            fs::set_permissions(&own, fs::Permissions::from_mode(0o750))?;
        }
        Err(error) => return Err(error),
    }
    grant_paths(name, root, &logs, &own)?;
    Ok(own)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names() {
        for name in ["_zs-zeocouncil", "nobody", "svc.1"] {
            assert!(valid_name(name), "{name}");
        }
        for name in ["", "-x", "a/b", "a b", &"x".repeat(33)] {
            assert!(!valid_name(name), "{name}");
        }
    }

    #[test]
    fn ancestors_and_grant_on_disposable_root() {
        let fixture = crate::audit::Fixture::new();
        let parent = fixture.0.join("parent");
        let root = parent.join("zeo");
        fs::create_dir_all(root.join("logs")).unwrap();
        fs::set_permissions(&root, fs::Permissions::from_mode(0o700)).unwrap();

        fs::set_permissions(&parent, fs::Permissions::from_mode(0o775)).unwrap();
        assert!(unsafe_ancestors(&root)
            .unwrap()
            .iter()
            .any(|(path, mode)| path == &parent && *mode == 0o775));
        fs::set_permissions(&parent, fs::Permissions::from_mode(0o1777)).unwrap();
        assert!(!unsafe_ancestors(&root)
            .unwrap()
            .iter()
            .any(|(path, _)| path == &parent));
        fs::set_permissions(&parent, fs::Permissions::from_mode(0o755)).unwrap();

        // `nobody` exists on macOS and Linux; the grant is idempotent.
        let own = grant(&root, "nobody", "nobody-logs").unwrap();
        assert_eq!(own, root.join("logs/nobody-logs"));
        grant(&root, "nobody", "nobody-logs").unwrap();
        #[cfg(target_os = "macos")]
        {
            let listing = |path: &Path| {
                String::from_utf8(
                    Command::new("/bin/ls")
                        .arg("-led")
                        .arg(path)
                        .output()
                        .unwrap()
                        .stdout,
                )
                .unwrap()
            };
            assert_eq!(
                listing(&root).matches("user:nobody allow search").count(),
                1
            );
            assert!(listing(&own).contains("file_inherit,directory_inherit"));
        }
        assert!(grant(&root, "no-such-account-zeo", "x").is_err());
        assert!(grant(&root, "../x", "x").is_err());
        assert!(grant(&root, "nobody", "../x").is_err());
    }
}
