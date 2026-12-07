mod audit;

use std::{env, io, process::ExitCode};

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
    if args.len() == 4
        && args[0] == "host"
        && args[1] == "audit"
        && args[2] == "--layout-only"
        && args[3] == "--write-report"
    {
        return match audit::write_layout_report() {
            Ok(()) => {
                eprintln!("Audit report saved with A1 through A3 incomplete");
                ExitCode::FAILURE
            }
            Err(error) => {
                eprintln!("Audit report failed: {error}");
                ExitCode::from(2)
            }
        };
    }
    if args.len() != 3 || args[0] != "host" || args[1] != "audit" || args[2] != "--layout-only" {
        eprintln!("usage: zeo host audit --layout-only [--write-report]");
        return ExitCode::from(2);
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
