mod go_flags;
mod rust_flags;
mod sensitive_flags;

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

#[derive(Clone, Copy)]
enum Preview {
    CompileAndRun,
    CliFlags,
}

impl Preview {
    fn label(self) -> &'static str {
        match self {
            Self::CompileAndRun => "L1 compile-and-run preview",
            Self::CliFlags => "L7 CLI flag preview",
        }
    }

    fn includes(self, path: &Path) -> bool {
        match self {
            Self::CompileAndRun => is_shell_surface(path),
            Self::CliFlags => match path.extension().and_then(|extension| extension.to_str()) {
                Some("go") => !path
                    .file_name()
                    .is_some_and(|name| name.as_encoded_bytes().ends_with(b"_test.go")),
                Some("rs") => true,
                _ => false,
            },
        }
    }
}

fn scan(repo: &Path, preview: Preview) -> io::Result<usize> {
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
    let mut cli_flags = match preview {
        Preview::CompileAndRun => None,
        Preview::CliFlags => Some(go_flags::GoFlags::new()?),
    };
    for bytes in output.stdout.split(|byte| *byte == 0) {
        let path = Path::new(std::ffi::OsStr::from_bytes(bytes));
        if !preview.includes(path) {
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
        if let Some(checker) = &mut cli_flags {
            let findings_in_file = match path.extension().and_then(|extension| extension.to_str()) {
                Some("go") => checker.check(&source),
                _ => rust_flags::check(&source),
            };
            for finding in findings_in_file
                .map_err(|error| io::Error::other(format!("{}: {error}", path.display())))?
            {
                eprintln!(
                    "{}:{}: L7: read --{} from stdin, the clipboard, or a file",
                    path.display(),
                    finding.line,
                    finding.name
                );
                findings += 1;
            }
            continue;
        }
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
    let preview = match (
        mode.and_then(|mode| mode.into_string().ok()).as_deref(),
        args.next(),
    ) {
        (Some("--compile-and-run-only"), None) => Preview::CompileAndRun,
        (Some("--cli-flags-only"), None) => Preview::CliFlags,
        _ => {
            eprintln!("usage: zeo-lint --compile-and-run-only|--cli-flags-only [worktree-root]");
            return ExitCode::from(2);
        }
    };
    match scan(repo.as_deref().unwrap_or_else(|| Path::new(".")), preview) {
        Ok(0) => {
            println!("{} passed", preview.label());
            ExitCode::SUCCESS
        }
        Ok(_) => ExitCode::FAILURE,
        Err(error) => {
            eprintln!("{} failed: {error}", preview.label());
            ExitCode::from(2)
        }
    }
}
