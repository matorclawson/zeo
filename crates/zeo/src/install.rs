//! `zeo install TOOL VERSION RELEASE_DIR`: verifies a signed release and places it at
//! `ZEO_ROOT/bin/TOOL/VERSION/TOOL` with its `MANIFEST.json`, the layout `zeo host audit` A3 checks.
//!
//! The release is copied into a private scratch directory first, and every check (Team ID,
//! signed SHA-256, code signature) runs on that copy, so the source cannot change between check
//! and install. The verified directory then moves into place in one rename that never replaces
//! an existing release.

use std::{
    fs::{self, File},
    io::{self, Read, Write},
    os::unix::fs::{OpenOptionsExt, PermissionsExt},
    path::{Path, PathBuf},
};

use rustix::fs::{renameat_with, RenameFlags, CWD};
use sha2::{Digest, Sha256};

use crate::audit_scan::{Manifest, TEAM_ID};

const MAX_MANIFEST: u64 = 64 * 1024;
const SIGNATURE: &str = "MANIFEST.json.sig";

/// Checks the staged executable's code signature: `Ok(None)` when it is signed by the approved
/// team, `Ok(Some(code))` with the audit finding code otherwise.
pub(super) type SignatureCheck = fn(&Path) -> io::Result<Option<&'static str>>;

pub(super) fn install(tool: &str, version: &str, release: &Path) -> io::Result<PathBuf> {
    let root = zeo_paths::configured_root()?;
    install_into(
        &root,
        tool,
        version,
        release,
        crate::audit_scan::signature_finding,
    )
}

pub(super) fn install_into(
    root: &Path,
    tool: &str,
    version: &str,
    release: &Path,
    signature: SignatureCheck,
) -> io::Result<PathBuf> {
    if !crate::service_users::valid_name(tool) || !crate::service_users::valid_name(version) {
        return Err(invalid(
            "tool and version must be 1-32 letters, digits, '_', '-' or '.'",
        ));
    }
    let bin = root.join("bin");
    require_dir(&bin)?;
    let tool_dir = bin.join(tool);
    let dest = tool_dir.join(version);
    if fs::symlink_metadata(&dest).is_ok() {
        return Err(io::Error::new(
            io::ErrorKind::AlreadyExists,
            format!("{} exists; a release is never replaced", dest.display()),
        ));
    }

    let stage = zeo_paths::create_scratch_in(root, "zeo-install")?;
    let result = stage_and_verify(&stage, tool, release, signature).and_then(|()| {
        // Only a verified release creates its tool directory, so a refusal leaves bin untouched.
        match fs::DirBuilder::new().create(&tool_dir) {
            Ok(()) => fs::set_permissions(&tool_dir, fs::Permissions::from_mode(0o755))?,
            Err(error) if error.kind() == io::ErrorKind::AlreadyExists => {}
            Err(error) => return Err(error),
        }
        require_dir(&tool_dir)?;
        fs::set_permissions(&stage, fs::Permissions::from_mode(0o755))?;
        renameat_with(CWD, &stage, CWD, &dest, RenameFlags::NOREPLACE).map_err(io::Error::from)
    });
    if result.is_err() {
        let _ = fs::remove_dir_all(&stage);
    }
    result.map(|()| dest)
}

fn stage_and_verify(
    stage: &Path,
    tool: &str,
    release: &Path,
    signature: SignatureCheck,
) -> io::Result<()> {
    let manifest_bytes = read_limited(&release.join("MANIFEST.json"), MAX_MANIFEST)?;
    let manifest: Manifest = serde_json::from_slice(&manifest_bytes)
        .map_err(|error| io::Error::new(io::ErrorKind::InvalidData, error))?;
    if !manifest.team_ok() {
        return Err(invalid_data(format!(
            "manifest team_id {} is not the approved {TEAM_ID}",
            manifest.team_id.as_deref().unwrap_or("(missing)")
        )));
    }

    // Stage everything first: the binary (hashed while copied), the manifest and, when present,
    // its detached signature. Checks then read only the private copies.
    let staged = stage.join(tool);
    let hash = copy_hashing(&release.join(tool), &staged)?;
    write_new(&stage.join("MANIFEST.json"), &manifest_bytes)?;
    match read_limited(&release.join(SIGNATURE), MAX_MANIFEST) {
        Ok(bytes) => write_new(&stage.join(SIGNATURE), &bytes)?,
        Err(error) if error.kind() == io::ErrorKind::NotFound => {}
        Err(error) => return Err(error),
    }

    // Signature first, then the signed hash (Runtime SOW 750 rev 85).
    match signature(&staged) {
        Ok(None) => {}
        Ok(Some(code)) => {
            return Err(invalid_data(format!(
                "{tool} signature check failed: {code}"
            )))
        }
        Err(error) if error.kind() == io::ErrorKind::Unsupported => {
            return Err(io::Error::new(
                io::ErrorKind::Unsupported,
                format!(
                    "signature verification is not available here yet ({error}); nothing installed"
                ),
            ))
        }
        Err(error) => return Err(error),
    }
    if !hash.eq_ignore_ascii_case(&manifest.signed_sha256) {
        return Err(invalid_data(format!(
            "{tool} sha256 {hash} does not match the manifest's signed_sha256"
        )));
    }
    Ok(())
}

fn write_new(path: &Path, bytes: &[u8]) -> io::Result<()> {
    let mut out = new_file(path, 0o644)?;
    out.write_all(bytes)?;
    out.sync_all()
}

/// Opens a regular file without following a final symbolic link.
fn open_source(path: &Path) -> io::Result<File> {
    let file = fs::OpenOptions::new()
        .read(true)
        .custom_flags(rustix::fs::OFlags::NOFOLLOW.bits() as i32)
        .open(path)?;
    if !file.metadata()?.is_file() {
        return Err(invalid_data(format!(
            "{} is not a regular file",
            path.display()
        )));
    }
    Ok(file)
}

fn read_limited(path: &Path, limit: u64) -> io::Result<Vec<u8>> {
    let mut bytes = Vec::new();
    open_source(path)?.take(limit + 1).read_to_end(&mut bytes)?;
    if bytes.len() as u64 > limit {
        return Err(invalid_data(format!("{} is too large", path.display())));
    }
    Ok(bytes)
}

fn new_file(path: &Path, mode: u32) -> io::Result<File> {
    let file = fs::OpenOptions::new()
        .write(true)
        .create_new(true)
        .mode(mode)
        .open(path)?;
    // The process umask may have narrowed the mode.
    file.set_permissions(fs::Permissions::from_mode(mode))?;
    Ok(file)
}

fn copy_hashing(from: &Path, to: &Path) -> io::Result<String> {
    let mut source = open_source(from)?;
    let mut out = new_file(to, 0o755)?;
    let mut digest = Sha256::new();
    let mut buffer = vec![0; 64 * 1024];
    loop {
        let read = source.read(&mut buffer)?;
        if read == 0 {
            break;
        }
        digest.update(&buffer[..read]);
        out.write_all(&buffer[..read])?;
    }
    out.sync_all()?;
    Ok(format!("{:x}", digest.finalize()))
}

fn require_dir(path: &Path) -> io::Result<()> {
    if fs::symlink_metadata(path)?.is_dir() {
        Ok(())
    } else {
        Err(invalid(&format!(
            "{} must be a directory, not a symbolic link or file",
            path.display()
        )))
    }
}

fn invalid(message: &str) -> io::Error {
    io::Error::new(io::ErrorKind::InvalidInput, message.to_owned())
}

fn invalid_data(message: String) -> io::Error {
    io::Error::new(io::ErrorKind::InvalidData, message)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn signed(_: &Path) -> io::Result<Option<&'static str>> {
        Ok(None)
    }

    fn unsigned(_: &Path) -> io::Result<Option<&'static str>> {
        Ok(Some("unsigned"))
    }

    fn linux(_: &Path) -> io::Result<Option<&'static str>> {
        Err(io::ErrorKind::Unsupported.into())
    }

    struct Fixture {
        _dir: crate::audit::Fixture,
        root: PathBuf,
        release: PathBuf,
    }

    /// A disposable ZEO_ROOT with a release directory holding `tool`.
    fn fixture(team: &str, digest: Option<&str>) -> Fixture {
        let dir = crate::audit::Fixture::new();
        let root = dir.0.clone();
        for dir in ["bin", "tmp", "release"] {
            fs::create_dir_all(root.join(dir)).unwrap();
        }
        let release = root.join("release");
        let body = b"\x7fELF fake release body";
        fs::write(release.join("tool"), body).unwrap();
        let actual = format!("{:x}", Sha256::digest(body));
        fs::write(
            release.join("MANIFEST.json"),
            format!(
                r#"{{"signed_sha256":"{}","team_id":"{team}"}}"#,
                digest.unwrap_or(&actual)
            ),
        )
        .unwrap();
        Fixture {
            _dir: dir,
            root,
            release,
        }
    }

    fn tmp_is_empty(fx: &Fixture) -> bool {
        fs::read_dir(fx.root.join("tmp")).unwrap().next().is_none()
    }

    #[test]
    fn installs_verified_release_once() {
        let fx = fixture(TEAM_ID, None);
        fs::write(fx.release.join(SIGNATURE), b"sig").unwrap();
        let dest = install_into(&fx.root, "tool", "1.0.0", &fx.release, signed).unwrap();
        assert_eq!(dest, fx.root.join("bin/tool/1.0.0"));
        assert_eq!(fs::read(dest.join(SIGNATURE)).unwrap(), b"sig");
        let mode = |p: &Path| fs::metadata(p).unwrap().permissions().mode() & 0o777;
        assert_eq!(mode(&dest), 0o755);
        assert_eq!(mode(&dest.join("tool")), 0o755);
        assert_eq!(mode(&dest.join("MANIFEST.json")), 0o644);
        assert_eq!(
            fs::read(dest.join("MANIFEST.json")).unwrap(),
            fs::read(fx.release.join("MANIFEST.json")).unwrap()
        );
        assert!(tmp_is_empty(&fx));
        let again = install_into(&fx.root, "tool", "1.0.0", &fx.release, signed).unwrap_err();
        assert_eq!(again.kind(), io::ErrorKind::AlreadyExists);
        assert!(tmp_is_empty(&fx));
    }

    #[test]
    fn refuses_bad_hash_team_signature_and_platform() {
        let cases: [(&str, &str, Option<&str>, SignatureCheck, io::ErrorKind); 3] = [
            (
                "hash",
                TEAM_ID,
                Some("00"),
                signed,
                io::ErrorKind::InvalidData,
            ),
            ("sig", TEAM_ID, None, unsigned, io::ErrorKind::InvalidData),
            ("linux", TEAM_ID, None, linux, io::ErrorKind::Unsupported),
        ];
        let mut cases = cases.to_vec();
        if cfg!(target_os = "macos") {
            // On Linux the signer principal replaces the Team ID (Runtime SOW 750 rev 85).
            cases.push((
                "team",
                "ABCDE12345",
                None,
                signed,
                io::ErrorKind::InvalidData,
            ));
        }
        for (name, team, digest, check, kind) in cases {
            let fx = fixture(team, digest);
            let error = install_into(&fx.root, "tool", "1.0.0", &fx.release, check).unwrap_err();
            assert_eq!(error.kind(), kind, "{name}: {error}");
            assert!(!fx.root.join("bin/tool").exists(), "{name}: bin touched");
            assert!(tmp_is_empty(&fx), "{name}: scratch left behind");
        }
    }

    #[test]
    fn refuses_symlinked_inputs_and_bad_names() {
        let fx = fixture(TEAM_ID, None);
        fs::rename(fx.release.join("tool"), fx.root.join("real")).unwrap();
        std::os::unix::fs::symlink(fx.root.join("real"), fx.release.join("tool")).unwrap();
        assert!(install_into(&fx.root, "tool", "1.0.0", &fx.release, signed).is_err());
        assert!(!fx.root.join("bin/tool").exists());
        assert!(tmp_is_empty(&fx));
        for (tool, version) in [("../x", "1"), ("tool", ".."), ("", "1"), ("tool", "a/b")] {
            let error = install_into(&fx.root, tool, version, &fx.release, signed).unwrap_err();
            assert_eq!(
                error.kind(),
                io::ErrorKind::InvalidInput,
                "{tool} {version}"
            );
        }
    }
}
