mod audit;
mod audit_mail;
mod audit_scan;
mod directories;
mod host_init;
mod install;
mod migrate;
mod migrate_apply;
mod schedule;
mod service_users;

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
        [host, init, options @ ..] if host == "host" && init == "init" => run_init(options),
        [host, audit, options @ ..] if host == "host" && audit == "audit" => run_audit(options),
        [host, migrate, plan] if host == "host" && migrate == "migrate-plan" => {
            run_migrate_plan(plan)
        }
        [host, migrate, plan] if host == "host" && migrate == "migrate-apply" => {
            run_migrate_apply(plan, false)
        }
        [host, migrate, plan] if host == "host" && migrate == "migrate-revert" => {
            run_migrate_apply(plan, true)
        }
        [host, schedule, account, client, seat, owners]
            if host == "host" && schedule == "schedule" =>
        {
            run_schedule(account, client, seat, owners)
        }
        [install, tool, version, release] if install == "install" => {
            run_install(tool, version, release)
        }
        _ => usage(),
    }
}

fn run_migrate_apply(plan: &OsString, revert: bool) -> ExitCode {
    let result = zeo_paths::configured_root().and_then(|root| {
        let requests = migrate::read_requests(Path::new(plan))?;
        if revert {
            migrate_apply::revert(&root, &requests)
        } else {
            migrate_apply::apply(&root, &requests)
        }
    });
    match result {
        Ok(applied) => {
            for entry in &applied {
                println!("{} {}", entry.status, entry.destination.display());
            }
            ExitCode::SUCCESS
        }
        Err(error) => {
            eprintln!("Migration refused: {error}");
            ExitCode::from(2)
        }
    }
}

fn run_migrate_plan(plan: &OsString) -> ExitCode {
    let result =
        zeo_paths::configured_root().and_then(|root| migrate::plan_file(&root, Path::new(plan)));
    match result {
        Ok(planned) => {
            match serde_json::to_string_pretty(&planned) {
                Ok(json) => println!("{json}"),
                Err(error) => {
                    eprintln!("Migration plan failed: {error}");
                    return ExitCode::from(2);
                }
            }
            if planned.iter().all(|entry| entry.status == "ok") {
                ExitCode::SUCCESS
            } else {
                eprintln!("Migration plan has entries that are not ok; nothing was changed");
                ExitCode::FAILURE
            }
        }
        Err(error) => {
            eprintln!("Migration plan failed: {error}");
            ExitCode::from(2)
        }
    }
}

fn run_schedule(
    account: &OsString,
    client: &OsString,
    seat: &OsString,
    owners: &OsString,
) -> ExitCode {
    let (Some(account), Some(seat)) = (account.to_str(), seat.to_str()) else {
        return usage();
    };
    let result = zeo_paths::configured_root().and_then(|root| {
        let zeo = env::current_exe()?.canonicalize()?;
        let job = schedule::Job {
            root: &root,
            zeo: &zeo,
            account,
            client: Path::new(client),
            seat,
            owners: Path::new(owners),
        };
        schedule::write(&job, schedule::Kind::native())
    });
    match result {
        Ok((files, commands)) => {
            for file in &files {
                println!("Wrote {}", file.display());
            }
            println!("Operator, to install as root: {commands}");
            ExitCode::SUCCESS
        }
        Err(error) => {
            eprintln!("Schedule refused: {error}");
            ExitCode::from(2)
        }
    }
}

fn run_install(tool: &OsString, version: &OsString, release: &OsString) -> ExitCode {
    let (Some(tool), Some(version)) = (tool.to_str(), version.to_str()) else {
        return usage();
    };
    match install::install(tool, version, Path::new(release)) {
        Ok(dest) => {
            println!("Installed {tool} {version} at {}", dest.display());
            ExitCode::SUCCESS
        }
        Err(error) => {
            eprintln!("Install refused: {error}");
            ExitCode::from(2)
        }
    }
}

fn run_init(options: &[OsString]) -> ExitCode {
    let mut services = Vec::new();
    let mut rest = options;
    while let [flag, name, tail @ ..] = rest {
        match (flag.to_str(), name.to_str()) {
            (Some("--service-user"), Some(spec)) => {
                let (account, folder) = spec.split_once('=').unwrap_or((spec, spec));
                if !service_users::valid_name(account) || !service_users::valid_name(folder) {
                    return usage();
                }
                services.push((account.to_owned(), folder.to_owned()));
                rest = tail;
            }
            _ => return usage(),
        }
    }
    if !rest.is_empty() {
        return usage();
    }
    let root = match host_init::init() {
        Ok(root) => root,
        Err(error) => {
            eprintln!("Host init failed: {error}");
            return ExitCode::from(2);
        }
    };
    println!("Initialized host layout at {}", root.display());
    let unsafe_parents = match service_users::unsafe_ancestors(&root) {
        Ok(found) => found,
        Err(error) => {
            eprintln!("Host init failed: checking the root's parents: {error}");
            return ExitCode::from(2);
        }
    };
    for (path, mode) in &unsafe_parents {
        eprintln!(
            "Warning: {} is writable by others (mode {mode:04o}); others can rename ZEO_ROOT. Operator: chmod go-w '{}'",
            path.display(),
            path.display()
        );
    }
    if services.is_empty() {
        return ExitCode::SUCCESS;
    }
    if !unsafe_parents.is_empty() {
        eprintln!("Host init refused service users until every parent of ZEO_ROOT is protected.");
        return ExitCode::from(2);
    }
    for (name, folder) in &services {
        match service_users::grant(&root, name, folder) {
            Ok(path) => println!(
                "Granted {name} search on the root and its own folder {}",
                path.display()
            ),
            Err(error) => {
                eprintln!("Host init failed: service user {name}: {error}");
                return ExitCode::from(2);
            }
        }
    }
    ExitCode::SUCCESS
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
    eprintln!("usage: ZEO_ROOT=ABS_PATH zeo host init [--service-user ACCOUNT[=FOLDER]]...");
    eprintln!("       zeo host audit [--cleanup-stale] [--mail ABS_OAI_CLIENT SEAT OWNER_MAP]");
    eprintln!("       zeo host audit --layout-only [--write-report]");
    eprintln!("       zeo host schedule ACCOUNT ABS_OAI_CLIENT SEAT OWNER_MAP");
    eprintln!("       zeo host migrate-plan|migrate-apply|migrate-revert PLAN.json");
    eprintln!("       ZEO_ROOT=ABS_PATH zeo install TOOL VERSION RELEASE_DIR");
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
