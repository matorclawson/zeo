use std::{
    fs::File,
    io::{self, Write},
    os::fd::OwnedFd,
    path::{Component, Path},
    process::Command,
    time::{SystemTime, UNIX_EPOCH},
};

use rustix::fs::{self, AtFlags, Mode, OFlags, CWD};
use serde::Serialize;
use unicode_general_category::{get_general_category, GeneralCategory};

const MAX_FINDINGS: usize = 200;
const MAX_REPORT_BYTES: usize = 256 * 1024;
const DIRECTORY: OFlags = OFlags::RDONLY
    .union(OFlags::DIRECTORY)
    .union(OFlags::NOFOLLOW)
    .union(OFlags::CLOEXEC);

#[derive(Serialize)]
struct Report<'a> {
    v: u8,
    host: &'a str,
    user: &'a str,
    tool: &'static str,
    version: &'static str,
    root: &'a str,
    started: u64,
    finished: u64,
    interval: u64,
    rules: Rules,
    findings: Vec<Finding<'a>>,
    truncated: bool,
}

#[derive(Serialize)]
#[serde(rename_all = "UPPERCASE")]
struct Rules {
    a1: Rule,
    a2: Rule,
    a3: Rule,
    a4: Rule,
}

#[derive(Serialize)]
struct Rule {
    status: &'static str,
    count: usize,
    #[serde(skip_serializing_if = "Option::is_none")]
    error: Option<&'static str>,
}

impl Rule {
    fn failed(error: &'static str) -> Self {
        Self {
            status: "failed",
            count: 0,
            error: Some(error),
        }
    }
}

#[derive(Serialize)]
struct Finding<'a> {
    rule: &'static str,
    code: &'static str,
    path: &'a str,
    owner: &'a str,
    tool: &'static str,
    since: u64,
    deleted: bool,
}

pub fn write_layout_report() -> io::Result<()> {
    let started = timestamp()?;
    let root = zeo_paths::configured_root()?;
    let root_text = report_path(&root)
        .ok_or_else(|| io::Error::new(io::ErrorKind::InvalidInput, "invalid audit report root"))?;
    let user = current_user()?;
    let uname = rustix::system::uname();
    let host = uname.nodename().to_str().map_err(io::Error::other)?;
    if host.is_empty() || !host.chars().all(valid_text_character) {
        return Err(io::Error::new(
            io::ErrorKind::InvalidData,
            "invalid hostname",
        ));
    }

    let directory = report_directory(&root)?;
    let (layout, error) = match zeo_paths::audit_layout(&root) {
        Ok(layout) => {
            let error = (!layout.missing.is_empty()).then_some("missing");
            (layout, error)
        }
        Err(error) => {
            let reason = match error.kind() {
                io::ErrorKind::NotFound => "missing",
                io::ErrorKind::PermissionDenied => "permission",
                io::ErrorKind::TimedOut => "timeout",
                _ => "other",
            };
            (zeo_paths::LayoutFindings::default(), Some(reason))
        }
    };
    let count = layout.unexpected.len();
    let findings: Vec<_> = layout
        .unexpected
        .iter()
        .filter_map(|path| report_path(path))
        .take(MAX_FINDINGS)
        .map(|path| Finding {
            rule: "A4",
            code: "unknown_folder",
            path,
            owner: &user,
            tool: "",
            since: started,
            deleted: false,
        })
        .collect();

    let report = Report {
        v: 1,
        host,
        user: &user,
        tool: "zeo",
        version: env!("CARGO_PKG_VERSION"),
        root: root_text,
        started,
        finished: timestamp()?.max(started),
        interval: 3600,
        rules: Rules {
            a1: Rule::failed("other"),
            a2: Rule::failed("other"),
            a3: Rule::failed("other"),
            a4: Rule {
                status: if error.is_some() { "failed" } else { "ran" },
                count,
                error,
            },
        },
        truncated: findings.len() < count,
        findings,
    };
    let bytes = encode_report(report)?;
    publish_report(&directory, &user, &bytes)
}

fn encode_report(mut report: Report<'_>) -> io::Result<Vec<u8>> {
    let bytes = serde_json::to_vec(&report)?;
    if bytes.len() <= MAX_REPORT_BYTES {
        return Ok(bytes);
    }

    // "true" is one byte shorter than "false". Each removed item also drops its separator.
    let mut size = bytes.len() - usize::from(!report.truncated);
    report.truncated = true;
    while size > MAX_REPORT_BYTES {
        let finding = report.findings.pop().ok_or_else(|| {
            io::Error::new(
                io::ErrorKind::InvalidData,
                "audit report exceeds the size limit",
            )
        })?;
        size -= serde_json::to_vec(&finding)?.len() + usize::from(!report.findings.is_empty());
    }
    Ok(serde_json::to_vec(&report)?)
}

fn valid_text_character(character: char) -> bool {
    !matches!(
        get_general_category(character),
        GeneralCategory::Control | GeneralCategory::Format
    )
}

fn report_path(path: &Path) -> Option<&str> {
    let text = path.to_str()?;
    (path.is_absolute() && text.len() <= 1024 && text.chars().all(valid_text_character))
        .then_some(text)
}

fn timestamp() -> io::Result<u64> {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|duration| duration.as_secs())
        .map_err(io::Error::other)
}

fn current_user() -> io::Result<String> {
    let output = Command::new("/usr/bin/id").arg("-un").output()?;
    let name = String::from_utf8(output.stdout).map_err(io::Error::other)?;
    let name = name.strip_suffix('\n').unwrap_or(&name);
    if !output.status.success()
        || name.is_empty()
        || name == "."
        || name == ".."
        || name.contains('/')
        || !name.chars().all(valid_text_character)
    {
        return Err(io::Error::new(
            io::ErrorKind::InvalidData,
            "invalid audit account",
        ));
    }
    Ok(name.to_owned())
}

fn report_directory(root: &Path) -> io::Result<OwnedFd> {
    // Walk with directory descriptors so a symlink swap cannot redirect publication.
    let mut directory = fs::openat(CWD, "/", DIRECTORY, Mode::empty())?;
    for component in root.components() {
        if let Component::Normal(name) = component {
            directory = fs::openat(&directory, name, DIRECTORY, Mode::empty())?;
        }
    }
    directory = fs::openat(&directory, "state", DIRECTORY, Mode::empty())?;
    for name in ["zeo", "audit"] {
        directory = match fs::openat(&directory, name, DIRECTORY, Mode::empty()) {
            Ok(child) => child,
            Err(rustix::io::Errno::NOENT) => {
                match fs::mkdirat(&directory, name, Mode::from_raw_mode(0o755)) {
                    Ok(()) | Err(rustix::io::Errno::EXIST) => {}
                    Err(error) => return Err(error.into()),
                }
                fs::openat(&directory, name, DIRECTORY, Mode::empty())?
            }
            Err(error) => return Err(error.into()),
        };
    }
    Ok(directory)
}

fn publish_report(directory: &OwnedFd, user: &str, bytes: &[u8]) -> io::Result<()> {
    let temporary = format!(".audit-{:032x}.tmp", fastrand::u128(..));
    let destination = format!("{user}.json");
    let mut file = File::from(fs::openat(
        directory,
        temporary.as_str(),
        OFlags::WRONLY | OFlags::CREATE | OFlags::EXCL | OFlags::CLOEXEC,
        Mode::from_raw_mode(0o600),
    )?);
    let result = (|| {
        file.write_all(bytes)?;
        fs::fchmod(&file, Mode::from_raw_mode(0o640))?;
        file.sync_all()?;
        fs::renameat(
            directory,
            temporary.as_str(),
            directory,
            destination.as_str(),
        )?;
        Ok(())
    })();
    if result.is_err() {
        let _ = fs::unlinkat(directory, temporary.as_str(), AtFlags::empty());
    }
    result
}
