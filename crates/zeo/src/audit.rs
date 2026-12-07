use std::{
    fs::File,
    io::{self, Write},
    os::fd::OwnedFd,
    path::{Component, Path},
    process::Command,
    time::{SystemTime, UNIX_EPOCH},
};

use crate::{audit_mail, audit_scan};
use rustix::fs::{self, AtFlags, Mode, OFlags, CWD};
use serde::Serialize;
use unicode_general_category::{get_general_category, GeneralCategory};

const MAX_FINDINGS: usize = 200;
const MAX_REPORT_BYTES: usize = 256 * 1024;
pub(super) const DIRECTORY: OFlags = OFlags::RDONLY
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
    findings: Vec<ReportedFinding<'a>>,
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
pub(super) struct Rule {
    pub(super) status: &'static str,
    pub(super) count: usize,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub(super) error: Option<&'static str>,
}

impl Rule {
    pub(super) fn failed(error: &'static str) -> Self {
        Self {
            status: "failed",
            count: 0,
            error: Some(error),
        }
    }
}

#[derive(Serialize)]
pub(super) struct Finding {
    pub(super) rule: &'static str,
    pub(super) code: &'static str,
    pub(super) path: String,
    pub(super) tool: String,
    pub(super) since: u64,
    pub(super) deleted: bool,
}

#[derive(Serialize)]
struct ReportedFinding<'a> {
    #[serde(flatten)]
    finding: &'a Finding,
    owner: &'a str,
}

pub fn write_report(
    layout_only: bool,
    cleanup_stale: bool,
    mail: Option<&audit_mail::Mailbox>,
) -> io::Result<bool> {
    let started = timestamp()?;
    let day = started / 86_400;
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
        Err(error) => (
            zeo_paths::LayoutFindings::default(),
            Some(error_code(&error)),
        ),
    };
    let (a1, a2, a3, mut findings) = if layout_only {
        (
            Rule::failed("other"),
            Rule::failed("other"),
            Rule::failed("other"),
            Vec::new(),
        )
    } else {
        let mut a1 = audit_scan::new_executables(&root, started);
        let mut a2 = audit_scan::stale_temp(&root, started, cleanup_stale, |finding| {
            mail.map_or(Ok(()), |mail| mail.send(host, &user, finding, day))
        });
        let mut a3 = audit_scan::installed_binaries(&root);
        a1.findings.append(&mut a2.findings);
        a1.findings.append(&mut a3.findings);
        (a1.rule, a2.rule, a3.rule, a1.findings)
    };
    let a4 = Rule {
        status: if error.is_some() { "failed" } else { "ran" },
        count: layout.unexpected.len(),
        error,
    };
    findings.extend(
        layout
            .unexpected
            .iter()
            .filter_map(|path| report_path(path))
            .map(|path| Finding {
                rule: "A4",
                code: "unknown_folder",
                path: path.into(),
                tool: String::new(),
                since: started,
                deleted: false,
            }),
    );
    findings.sort_unstable_by(|a, b| (a.rule, &a.path, a.code).cmp(&(b.rule, &b.path, b.code)));
    let total = [&a1, &a2, &a3, &a4]
        .iter()
        .map(|rule| rule.count)
        .sum::<usize>();
    let passed = total == 0 && [&a1, &a2, &a3, &a4].iter().all(|rule| rule.error.is_none());
    let finished = timestamp()?.max(started);
    let report = Report {
        v: 1,
        host,
        user: &user,
        tool: "zeo",
        version: env!("CARGO_PKG_VERSION"),
        root: root_text,
        started,
        finished,
        interval: 3600,
        rules: Rules { a1, a2, a3, a4 },
        truncated: total > findings.len().min(MAX_FINDINGS),
        findings: findings
            .iter()
            .take(MAX_FINDINGS)
            .map(|finding| ReportedFinding {
                finding,
                owner: &user,
            })
            .collect(),
    };
    let bytes = encode_report(report)?;
    publish_report(&directory, &user, &bytes)?;
    if let Some(mail) = mail {
        mail.deliver(host, &user, &findings, day)?;
    }
    Ok(passed)
}

pub(super) fn error_code(error: &io::Error) -> &'static str {
    match error.kind() {
        io::ErrorKind::NotFound => "missing",
        io::ErrorKind::PermissionDenied => "permission",
        io::ErrorKind::TimedOut => "timeout",
        _ => "other",
    }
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

pub(super) fn report_path(path: &Path) -> Option<&str> {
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

pub(super) fn open_directory(root: &Path) -> io::Result<OwnedFd> {
    // Walk with directory descriptors so a symlink swap cannot redirect publication.
    let mut directory = fs::openat(CWD, "/", DIRECTORY, Mode::empty())?;
    for component in root.components() {
        if let Component::Normal(name) = component {
            directory = fs::openat(&directory, name, DIRECTORY, Mode::empty())?;
        }
    }
    Ok(directory)
}

fn report_directory(root: &Path) -> io::Result<OwnedFd> {
    let root = open_directory(root)?;
    let mut directory = fs::openat(&root, "state", DIRECTORY, Mode::empty())?;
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

#[cfg(test)]
pub(super) struct Fixture(pub(super) std::path::PathBuf);

#[cfg(test)]
impl Fixture {
    pub(super) fn new() -> Self {
        let base = std::env::var_os("ZEO_AUDIT_FIXTURES")
            .map_or_else(
                || std::env::current_dir().unwrap(),
                std::path::PathBuf::from,
            )
            .canonicalize()
            .unwrap();
        let path = base.join(format!(".audit-fixture-{:032x}", fastrand::u128(..)));
        std::fs::create_dir(&path).unwrap();
        Self(path)
    }
}

#[cfg(test)]
impl Drop for Fixture {
    fn drop(&mut self) {
        let _ = std::fs::remove_dir_all(&self.0);
    }
}
