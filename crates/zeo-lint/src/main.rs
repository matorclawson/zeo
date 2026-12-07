use std::{
    env, fs, io,
    os::unix::ffi::OsStrExt,
    path::{Path, PathBuf},
    process::{Command, ExitCode},
};

fn is_shell_surface(path: &Path) -> bool {
    let name = path.file_name().unwrap_or_default();
    name == "Makefile"
        || name == "makefile"
        || path.starts_with(".githooks")
        || path.starts_with("hooks")
        || matches!(
            path.extension().and_then(|value| value.to_str()),
            Some("sh" | "bash" | "zsh" | "mk")
        )
}

fn compile_and_run(line: &str) -> Option<&'static str> {
    let line = line.trim_start().trim_start_matches(['@', '+', '-']);
    if line.starts_with('#') {
        return None;
    }

    let words: Vec<_> = line
        .split(|ch: char| ch.is_whitespace() || ";|&()".contains(ch))
        .filter(|word| !word.is_empty())
        .take_while(|word| !word.starts_with('#'))
        .collect();
    for (index, pair) in words.windows(2).enumerate() {
        let program = pair[0].rsplit('/').next().unwrap_or_default();
        match (program, pair[1]) {
            ("go", "run") => return Some("go run"),
            ("cargo", "run") => return Some("cargo run"),
            ("cargo", "install")
                if words[index + 2..]
                    .iter()
                    .any(|arg| *arg == "--path" || arg.starts_with("--path=")) =>
            {
                return Some("cargo install from a path");
            }
            _ => {}
        }
    }
    None
}

fn scan(repo: &Path) -> io::Result<usize> {
    let repo = fs::canonicalize(repo)?;
    let prefix = Command::new("git")
        .current_dir(&repo)
        .args(["rev-parse", "--show-prefix"])
        .output()?;
    if !prefix.status.success() || prefix.stdout != b"\n" {
        return Err(io::Error::new(
            io::ErrorKind::InvalidInput,
            "expected the root of a Git worktree",
        ));
    }

    let output = Command::new("git")
        .current_dir(&repo)
        .args(["ls-files", "--cached", "--deduplicate", "-z"])
        .output()?;
    if !output.status.success() {
        return Err(io::Error::other(
            String::from_utf8_lossy(&output.stderr).trim().to_owned(),
        ));
    }

    let mut findings = 0;
    for bytes in output.stdout.split(|byte| *byte == 0) {
        let path = Path::new(std::ffi::OsStr::from_bytes(bytes));
        if !is_shell_surface(path) {
            continue;
        }
        let full_path = repo.join(path);
        if fs::canonicalize(&full_path)? != full_path || !fs::metadata(&full_path)?.is_file() {
            return Err(io::Error::other(format!(
                "expected a regular file inside the worktree: {}",
                path.display()
            )));
        }
        let source = fs::read_to_string(full_path)?;
        for (index, line) in source.lines().enumerate() {
            if let Some(command) = compile_and_run(line) {
                eprintln!("{}:{}: L1: {command}", path.display(), index + 1);
                findings += 1;
            }
        }
    }
    Ok(findings)
}

fn main() -> ExitCode {
    let mut args = env::args_os().skip(1);
    let mode = args.next();
    let repo = args.next().map(PathBuf::from);
    if mode.as_deref() != Some("--compile-and-run-only".as_ref()) || args.next().is_some() {
        eprintln!("usage: zeo-lint --compile-and-run-only [worktree-root]");
        return ExitCode::from(2);
    }
    match scan(repo.as_deref().unwrap_or_else(|| Path::new("."))) {
        Ok(0) => {
            println!("L1 compile-and-run preview passed");
            ExitCode::SUCCESS
        }
        Ok(_) => ExitCode::FAILURE,
        Err(error) => {
            eprintln!("L1 preview failed: {error}");
            ExitCode::from(2)
        }
    }
}
