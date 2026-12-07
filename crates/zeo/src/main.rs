mod audit;
mod audit_mail;
mod audit_scan;
mod directories;
mod host_init;

use std::{env, ffi::OsString, io, path::Path, process::ExitCode};

fn audit_layout() -> io::Result<bool> {
    let root = zeo_paths::configured_root()?;
    let findings = zeo_paths::audit_layout(&root)?;
    for path in &findings.missing {
        eprintln!("A4 missing required directory: {}", path.display());
    }
    for path in &findings.unexpected {
        eprintln!("A4 unexpected layout entry: {}", path.display());
    }
    Ok(findings.missing.is_empty() && findings.unexpected.is_empty())
}

fn main() -> ExitCode {
    let args: Vec<_> = env::args_os().skip(1).collect();
    match args.as_slice() {
        [host, init] if host == "host" && init == "init" => match host_init::init() {
            Ok(root) => {
                println!("Initialized host layout at {}", root.display());
                ExitCode::SUCCESS
            }
            Err(error) => {
                eprintln!("Host init failed: {error}");
                ExitCode::from(2)
            }
        },
        [host, audit, options @ ..] if host == "host" && audit == "audit" => run_audit(options),
        _ => usage(),
    }
}

fn run_audit(options: &[OsString]) -> ExitCode {
    if options == ["--layout-only", "--write-report"] {
        return run_report(true, false, None);
    }
    if options != ["--layout-only"] {
        let cleanup = options.first().is_some_and(|arg| arg == "--cleanup-stale");
        let options = &options[usize::from(cleanup)..];
        let mailbox = match options {
            [] => None,
            [flag, client, seat, owners] if flag == "--mail" => {
                let Some(seat) = seat.to_str() else {
                    return usage();
                };
                match audit_mail::Mailbox::new(client.into(), seat.into(), Path::new(owners)) {
                    Ok(mailbox) => Some(mailbox),
                    Err(error) => {
                        eprintln!("Audit mail configuration failed: {error}");
                        return ExitCode::from(2);
                    }
                }
            }
            _ => return usage(),
        };
        return run_report(false, cleanup, mailbox.as_ref());
    }
    match audit_layout() {
        Ok(true) => {
            println!("A4 layout check passed");
            ExitCode::SUCCESS
        }
        Ok(false) => ExitCode::FAILURE,
        Err(error) => {
            eprintln!("A4 layout check failed: {error}");
            ExitCode::from(2)
        }
    }
}

fn usage() -> ExitCode {
    eprintln!("usage: ZEO_ROOT=ABS_PATH zeo host init");
    eprintln!("       zeo host audit [--cleanup-stale] [--mail ABS_OAI_CLIENT SEAT OWNER_MAP]");
    eprintln!("       zeo host audit --layout-only [--write-report]");
    ExitCode::from(2)
}

fn run_report(preview: bool, cleanup: bool, mailbox: Option<&audit_mail::Mailbox>) -> ExitCode {
    match audit::write_report(preview, cleanup, mailbox) {
        Ok(true) => ExitCode::SUCCESS,
        Ok(false) => {
            if preview {
                eprintln!("Audit report saved with A1 through A3 incomplete");
            }
            ExitCode::FAILURE
        }
        Err(error) => {
            eprintln!("Audit failed: {error}");
            ExitCode::from(2)
        }
    }
}
