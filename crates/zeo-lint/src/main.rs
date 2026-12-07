mod build_hygiene;
mod go_flags;
mod go_paths;
mod release_profile;
mod rust_flags;
mod sensitive_flags;
mod stray_paths;
mod web_values;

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

fn is_code_surface(path: &Path) -> bool {
    let name = path
        .file_name()
        .and_then(|value| value.to_str())
        .unwrap_or_default();
    if name.ends_with("_test.go")
        || name.contains(".test.")
        || name.contains(".spec.")
        || name.starts_with("test_")
    {
        return false;
    }
    matches!(
        path.extension().and_then(|value| value.to_str()),
        Some("go" | "rs" | "py" | "js" | "mjs" | "cjs" | "ts" | "tsx" | "jsx")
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
    WebValues,
    StrayPaths,
    BuildHygiene,
    ReleaseProfile,
    GoPaths,
}

impl Preview {
    fn label(self) -> &'static str {
        match self {
            Self::CompileAndRun => "L1 compile-and-run preview",
            Self::CliFlags => "L7 CLI flag preview",
            Self::WebValues => "L7 web value preview",
            Self::StrayPaths => "L2 stray path preview",
            Self::BuildHygiene => "L5 build hygiene preview",
            Self::ReleaseProfile => "L6 release profile preview",
            Self::GoPaths => "L4 Go path preview",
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
            Self::WebValues => web_values::is_web_surface(path),
            Self::BuildHygiene => build_hygiene::is_build_script(path),
            Self::ReleaseProfile => false,
            Self::GoPaths => {
                path.extension().is_some_and(|extension| extension == "go")
                    && !path
                        .file_name()
                        .is_some_and(|name| name.as_encoded_bytes().ends_with(b"_test.go"))
            }
            Self::StrayPaths => {
                is_shell_surface(path) || is_code_surface(path) || path.extension().is_none()
            }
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
        Preview::CompileAndRun
        | Preview::WebValues
        | Preview::StrayPaths
        | Preview::BuildHygiene
        | Preview::ReleaseProfile
        | Preview::GoPaths => None,
        Preview::CliFlags => Some(go_flags::GoFlags::new()?),
    };
    let mut web = WebState::default();
    let mut go_paths = match preview {
        Preview::GoPaths => Some(go_paths::GoPaths::new()?),
        _ => None,
    };
    if let Preview::BuildHygiene | Preview::ReleaseProfile = preview {
        let tracked: std::collections::BTreeSet<String> = output
            .stdout
            .split(|byte| *byte == 0)
            .filter(|bytes| !bytes.is_empty())
            .map(|bytes| String::from_utf8_lossy(bytes).into_owned())
            .collect();
        let makefile = if tracked.contains("Makefile") {
            Some(fs::read_to_string(repo.join("Makefile"))?)
        } else {
            None
        };
        let repository = if let Preview::ReleaseProfile = preview {
            let cargo_toml = if tracked.contains("Cargo.toml") {
                Some(fs::read_to_string(repo.join("Cargo.toml"))?)
            } else {
                None
            };
            release_profile::findings(cargo_toml.as_deref(), makefile.as_deref())
        } else {
            build_hygiene::repository_findings(&tracked, makefile.as_deref())
        };
        let rule = if let Preview::ReleaseProfile = preview {
            "L6"
        } else {
            "L5"
        };
        for finding in repository {
            let (subject, message) = finding.split_once(": ").unwrap_or(("repository", &finding));
            eprintln!("{subject}: {rule}: {message}");
            findings += 1;
        }
    }
    for bytes in output.stdout.split(|byte| *byte == 0) {
        if bytes.is_empty() {
            continue;
        }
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
        if let Preview::WebValues = preview {
            findings += web.visit(path, source);
            continue;
        }
        if let Some(checker) = &mut go_paths {
            for finding in checker
                .check(&source)
                .map_err(|error| io::Error::other(format!("{}: {error}", path.display())))?
            {
                eprintln!(
                    "{}:{}: L4: {} outside ZEO_ROOT; use a ZEO_ROOT path",
                    path.display(),
                    finding.line,
                    finding.call
                );
                findings += 1;
            }
            continue;
        }
        if let Preview::BuildHygiene = preview {
            if let Some(line) = build_hygiene::build_script_writes_outside_out_dir(&source) {
                eprintln!(
                    "{}:{line}: L5: build script writes files without OUT_DIR",
                    path.display()
                );
                findings += 1;
            }
            continue;
        }
        if let Preview::StrayPaths = preview {
            let shebang_script = path.extension().is_none()
                && source.lines().next().is_some_and(|line| {
                    line.starts_with("#!")
                        && ["sh", "bash", "zsh", "dash"].iter().any(|shell| {
                            line.split(|ch: char| ch == '/' || ch.is_whitespace())
                                .any(|word| word == *shell)
                        })
                });
            if path.extension().is_none() && !shebang_script && !is_shell_surface(path) {
                continue;
            }
            let found = if is_shell_surface(path) || shebang_script {
                stray_paths::check_shell(&source)
            } else {
                // Unit tests may name these paths as data; the rule covers shipped code.
                let shipped = source.split("#[cfg(test)]").next().unwrap_or_default();
                stray_paths::check_code(shipped)
            };
            for finding in &found {
                eprintln!("{}:{}: L2: {}", path.display(), finding.line, finding.what);
            }
            findings += found.len();
            continue;
        }
        if let Some(checker) = &mut cli_flags {
            let findings_in_file = match path.extension().and_then(|extension| extension.to_str()) {
                Some("go") => checker.check(&source),
                _ => rust_flags::check(&source),
            };
            for finding in findings_in_file
                .map_err(|error| io::Error::other(format!("{}: {error}", path.display())))?
                .into_iter()
                .filter(|finding| !sensitive_flags::allowed(&source, finding.line))
            {
                if finding.positional {
                    eprintln!(
                        "{}:{}: L7: positional argument <{}> takes a secret value; read it from stdin, the clipboard, or a file",
                        path.display(),
                        finding.line,
                        finding.name
                    );
                } else {
                    let dashes = if finding.name.starts_with('-') {
                        ""
                    } else {
                        "--"
                    };
                    eprintln!(
                        "{}:{}: L7: read {dashes}{} from stdin, the clipboard, or a file",
                        path.display(),
                        finding.line,
                        finding.name
                    );
                }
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
    if let Preview::WebValues = preview {
        findings += web.finish();
    }
    Ok(findings)
}

#[derive(Default)]
struct WebState {
    markers: usize,
    components: Vec<PathBuf>,
    tests: Vec<(PathBuf, String)>,
}

impl WebState {
    fn visit(&mut self, path: &Path, source: String) -> usize {
        if web_values::is_component_test(path) {
            self.tests.push((path.to_owned(), source));
            return 0;
        }
        if web_values::is_component(path) {
            self.markers += source.matches(web_values::MARKER).count();
            self.components.push(path.to_owned());
            return 0;
        }
        let findings = web_values::misplaced_markers(&source);
        self.markers += source.matches(web_values::MARKER).count();
        for finding in &findings {
            let place = if finding.tag.is_empty() {
                String::new()
            } else {
                format!(" on <{}>", finding.tag)
            };
            eprintln!(
                "{}:{}: L7: {}{place} renders outside the shared CopyableValue component",
                path.display(),
                finding.line,
                web_values::MARKER
            );
        }
        findings.len()
    }

    fn finish(self) -> usize {
        let mut findings = 0;
        if self.markers > 0 && self.components.is_empty() {
            eprintln!(
                "L7: {} marked value(s) found but no CopyableValue component is tracked",
                self.markers
            );
            findings += 1;
        }
        for component in &self.components {
            let siblings: Vec<_> = self
                .tests
                .iter()
                .filter(|(test, _)| test.parent() == component.parent())
                .collect();
            if siblings.is_empty() {
                eprintln!(
                    "{}: L7: the component has no CopyableValue test beside it",
                    component.display()
                );
                findings += 1;
                continue;
            }
            let best = siblings
                .iter()
                .map(|(test, source)| (test, web_values::missing_test_requirements(source)))
                .min_by_key(|(_, missing)| missing.len())
                .expect("at least one test");
            if !best.1.is_empty() {
                eprintln!(
                    "{}: L7: the component test does not cover {}",
                    best.0.display(),
                    best.1.join(", ")
                );
                findings += 1;
            }
        }
        findings
    }
}

const ALL: [Preview; 7] = [
    Preview::CompileAndRun,
    Preview::StrayPaths,
    Preview::GoPaths,
    Preview::BuildHygiene,
    Preview::ReleaseProfile,
    Preview::CliFlags,
    Preview::WebValues,
];

const USAGE: &str = "usage: zeo-lint [--all|--compile-and-run-only|--stray-paths-only|--go-paths-only|--build-hygiene-only|--release-profile-only|--cli-flags-only|--web-values-only] [worktree-root]\n\
    With --all (the default) every rule runs: L1, L2, L4, L5, L6 and L7 here; L3 is clippy.toml under make verify.\n\
    Exit 0 when clean, 1 on findings, 2 on scan or usage errors.";

fn main() -> ExitCode {
    let args: Vec<String> = match env::args_os()
        .skip(1)
        .map(|arg| arg.into_string())
        .collect()
    {
        Ok(args) => args,
        Err(_) => {
            eprintln!("{USAGE}");
            return ExitCode::from(2);
        }
    };
    let (mode, repo) = match args.as_slice() {
        [] => ("--all", None),
        [mode] if mode.starts_with("--") => (mode.as_str(), None),
        [repo] => ("--all", Some(repo.as_str())),
        [mode, repo] if mode.starts_with("--") => (mode.as_str(), Some(repo.as_str())),
        _ => {
            eprintln!("{USAGE}");
            return ExitCode::from(2);
        }
    };
    let previews: Vec<Preview> = match mode {
        "--all" => ALL.to_vec(),
        "--compile-and-run-only" => vec![Preview::CompileAndRun],
        "--cli-flags-only" => vec![Preview::CliFlags],
        "--web-values-only" => vec![Preview::WebValues],
        "--stray-paths-only" => vec![Preview::StrayPaths],
        "--build-hygiene-only" => vec![Preview::BuildHygiene],
        "--release-profile-only" => vec![Preview::ReleaseProfile],
        "--go-paths-only" => vec![Preview::GoPaths],
        _ => {
            eprintln!("{USAGE}");
            return ExitCode::from(2);
        }
    };
    let repo = Path::new(repo.unwrap_or("."));
    let mut status = 0u8;
    for preview in previews {
        match scan(repo, preview) {
            Ok(0) => println!("{} passed", preview.label()),
            Ok(count) => {
                println!("{} found {count} finding(s)", preview.label());
                status = status.max(1);
            }
            Err(error) => {
                eprintln!("{} failed: {error}", preview.label());
                status = 2;
            }
        }
    }
    ExitCode::from(status)
}
