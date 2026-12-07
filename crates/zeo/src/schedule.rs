//! `zeo host schedule ACCOUNT ABS_OAI_CLIENT SEAT OWNER_MAP`: writes the hourly audit job for one
//! account into `ZEO_ROOT/config/schedule/`, for the operator to install as root.
//!
//! macOS gets a LaunchDaemon (`UserName` runs it as the account), Linux a systemd service and
//! timer (`User=`). The job runs the installed `zeo` (it must live under `ZEO_ROOT/bin`, the copy
//! `zeo install` verified) as `zeo host audit --mail ...`, so findings reach their owners and the
//! v1 report lands where Harnessdoctor collects it. Output goes to `ZEO_ROOT/logs/<account>/`,
//! the folder `zeo host init --service-user ACCOUNT` grants. Nothing here needs or uses root.

use std::{
    fs, io,
    os::unix::fs::PermissionsExt,
    path::{Path, PathBuf},
};

#[derive(Clone, Copy, Debug, PartialEq)]
pub(super) enum Kind {
    Launchd,
    Systemd,
}

impl Kind {
    pub(super) fn native() -> Self {
        if cfg!(target_os = "macos") {
            Self::Launchd
        } else {
            Self::Systemd
        }
    }
}

pub(super) struct Job<'a> {
    pub(super) root: &'a Path,
    pub(super) zeo: &'a Path,
    pub(super) account: &'a str,
    pub(super) client: &'a Path,
    pub(super) seat: &'a str,
    pub(super) owners: &'a Path,
}

/// Validates the job and writes its files; returns them with the operator's install commands.
pub(super) fn write(job: &Job<'_>, kind: Kind) -> io::Result<(Vec<PathBuf>, String)> {
    check(job)?;
    let dir = job.root.join("config").join("schedule");
    fs::create_dir_all(&dir)?;
    fs::set_permissions(&dir, fs::Permissions::from_mode(0o755))?;
    let files = render(job, kind);
    let mut written = Vec::new();
    for (name, body) in &files {
        let path = dir.join(name);
        let partial = dir.join(format!(".{name}.partial"));
        fs::write(&partial, body)?;
        fs::set_permissions(&partial, fs::Permissions::from_mode(0o644))?;
        fs::rename(&partial, &path)?;
        written.push(path);
    }
    let commands = install_commands(job.account, kind, &written);
    Ok((written, commands))
}

fn check(job: &Job<'_>) -> io::Result<()> {
    if !crate::service_users::valid_name(job.account) || !crate::service_users::valid_name(job.seat)
    {
        return Err(invalid(
            "account and seat must be 1-32 letters, digits, '_', '-' or '.'",
        ));
    }
    for path in [job.root, job.zeo, job.client, job.owners] {
        let text = path.to_str().unwrap_or("");
        if !path.is_absolute()
            || text.is_empty()
            || text
                .chars()
                .any(|c| c.is_whitespace() || c.is_control() || "\"'\\%$`<>&".contains(c))
        {
            return Err(invalid(&format!(
                "{} must be an absolute path without spaces, quotes or shell, XML or unit specifiers",
                path.display()
            )));
        }
    }
    if !job.zeo.starts_with(job.root.join("bin")) {
        return Err(invalid(&format!(
            "{} is not an installed zeo; run the copy under {}/bin that zeo install placed",
            job.zeo.display(),
            job.root.display()
        )));
    }
    let logs = job.root.join("logs").join(job.account);
    if !fs::symlink_metadata(&logs).is_ok_and(|meta| meta.is_dir()) {
        return Err(invalid(&format!(
            "{} must be a directory the account can write; run zeo host init --service-user {}",
            logs.display(),
            job.account
        )));
    }
    Ok(())
}

pub(super) fn label(account: &str) -> String {
    format!("ac.zeo.host-audit.{account}")
}

fn render(job: &Job<'_>, kind: Kind) -> Vec<(String, String)> {
    let args = [
        job.zeo.to_str().unwrap_or_default(),
        "host",
        "audit",
        "--mail",
        job.client.to_str().unwrap_or_default(),
        job.seat,
        job.owners.to_str().unwrap_or_default(),
    ];
    let root = job.root.to_str().unwrap_or_default();
    let log = job
        .root
        .join("logs")
        .join(job.account)
        .join("host-audit.log");
    let log = log.to_str().unwrap_or_default();
    match kind {
        Kind::Launchd => {
            let label = label(job.account);
            let program: String = args
                .iter()
                .map(|arg| format!("\n        <string>{arg}</string>"))
                .collect();
            let plist = format!(
                r#"<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>{label}</string>
    <key>UserName</key>
    <string>{account}</string>
    <key>ProgramArguments</key>
    <array>{program}
    </array>
    <key>EnvironmentVariables</key>
    <dict>
        <key>ZEO_ROOT</key>
        <string>{root}</string>
    </dict>
    <key>StartInterval</key>
    <integer>3600</integer>
    <key>RunAtLoad</key>
    <true/>
    <key>ProcessType</key>
    <string>Background</string>
    <key>LowPriorityIO</key>
    <true/>
    <key>StandardOutPath</key>
    <string>{log}</string>
    <key>StandardErrorPath</key>
    <string>{log}</string>
</dict>
</plist>
"#,
                account = job.account,
            );
            vec![(format!("{label}.plist"), plist)]
        }
        Kind::Systemd => {
            let unit = format!("zeo-host-audit-{}", job.account);
            let exec = args.join(" ");
            let service = format!(
                "[Unit]\nDescription=zeo host audit for {account}\n\n[Service]\nType=oneshot\nUser={account}\n\
                 Environment=ZEO_ROOT={root}\nExecStart={exec}\nStandardOutput=append:{log}\n\
                 StandardError=append:{log}\nNice=10\nIOSchedulingClass=idle\n",
                account = job.account,
            );
            let timer = format!(
                "[Unit]\nDescription=hourly zeo host audit for {account}\n\n[Timer]\nOnCalendar=hourly\n\
                 Persistent=true\nRandomizedDelaySec=300\nUnit={unit}.service\n\n[Install]\nWantedBy=timers.target\n",
                account = job.account,
            );
            vec![
                (format!("{unit}.service"), service),
                (format!("{unit}.timer"), timer),
            ]
        }
    }
}

fn install_commands(account: &str, kind: Kind, files: &[PathBuf]) -> String {
    let shown: Vec<_> = files.iter().map(|f| f.display().to_string()).collect();
    match kind {
        Kind::Launchd => {
            let label = label(account);
            format!(
                "sudo install -o root -g wheel -m 0644 {} /Library/LaunchDaemons/{label}.plist && \
                 sudo launchctl bootstrap system /Library/LaunchDaemons/{label}.plist",
                shown[0]
            )
        }
        Kind::Systemd => format!(
            "sudo install -o root -g root -m 0644 {} /etc/systemd/system/ && sudo systemctl daemon-reload && \
             sudo systemctl enable --now zeo-host-audit-{account}.timer",
            shown.join(" ")
        ),
    }
}

fn invalid(message: &str) -> io::Error {
    io::Error::new(io::ErrorKind::InvalidInput, message.to_owned())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn layout(root: &Path) {
        for dir in ["bin/zeo/0.1.0", "config", "logs/zeogate"] {
            fs::create_dir_all(root.join(dir)).unwrap();
        }
    }

    #[test]
    fn writes_launchd_and_systemd_jobs() {
        let fixture = crate::audit::Fixture::new();
        let root = &fixture.0;
        layout(root);
        let zeo = root.join("bin/zeo/0.1.0/zeo");
        let job = Job {
            root,
            zeo: &zeo,
            account: "zeogate",
            client: Path::new("/usr/local/bin/oai"),
            seat: "zeo-maintainer",
            owners: Path::new("/etc/zeo/owners.json"),
        };
        let (files, commands) = write(&job, Kind::Launchd).unwrap();
        assert_eq!(
            files,
            [root.join("config/schedule/ac.zeo.host-audit.zeogate.plist")]
        );
        let plist = fs::read_to_string(&files[0]).unwrap();
        assert!(plist.contains("<string>zeogate</string>"));
        assert!(plist.contains("<integer>3600</integer>"));
        assert!(plist.contains(&format!("<string>{}</string>", zeo.display())));
        assert!(commands.contains("launchctl bootstrap system"));
        let mode = fs::metadata(&files[0]).unwrap().permissions().mode() & 0o777;
        assert_eq!(mode, 0o644);
        #[cfg(target_os = "macos")]
        assert!(std::process::Command::new("/usr/bin/plutil")
            .arg("-lint")
            .arg(&files[0])
            .stdout(std::process::Stdio::null())
            .status()
            .unwrap()
            .success());

        let (files, commands) = write(&job, Kind::Systemd).unwrap();
        assert_eq!(files.len(), 2);
        let service = fs::read_to_string(&files[0]).unwrap();
        assert!(service.contains("User=zeogate\n"));
        assert!(service.contains(&format!(
            "ExecStart={} host audit --mail /usr/local/bin/oai zeo-maintainer /etc/zeo/owners.json\n",
            zeo.display()
        )));
        assert!(fs::read_to_string(&files[1])
            .unwrap()
            .contains("OnCalendar=hourly\n"));
        assert!(commands.contains("enable --now zeo-host-audit-zeogate.timer"));
        // Regenerating replaces the files in place and leaves no partial file behind.
        write(&job, Kind::Systemd).unwrap();
        let names: Vec<_> = fs::read_dir(root.join("config/schedule"))
            .unwrap()
            .map(|e| e.unwrap().file_name())
            .collect();
        assert_eq!(names.len(), 3, "{names:?}");
    }

    #[test]
    fn refuses_uninstalled_zeo_unsafe_paths_and_missing_log_folder() {
        let fixture = crate::audit::Fixture::new();
        let root = &fixture.0;
        layout(root);
        let installed = root.join("bin/zeo/0.1.0/zeo");
        let elsewhere = root.join("work/zeo");
        let spaced = PathBuf::from("/usr/local/bin/o ai");
        let relative = PathBuf::from("oai");
        let cases: [(&Path, &str, &Path); 5] = [
            (&elsewhere, "zeogate", Path::new("/usr/local/bin/oai")),
            (&installed, "zeogate", &spaced),
            (&installed, "zeogate", &relative),
            (&installed, "nobody", Path::new("/usr/local/bin/oai")),
            (&installed, "bad name", Path::new("/usr/local/bin/oai")),
        ];
        for (zeo, account, client) in cases {
            let job = Job {
                root,
                zeo,
                account,
                client,
                seat: "zeo-maintainer",
                owners: Path::new("/etc/zeo/owners.json"),
            };
            assert!(
                write(&job, Kind::Launchd).is_err(),
                "{account} {zeo:?} {client:?}"
            );
        }
        assert!(!root.join("config/schedule").exists());
    }
}
