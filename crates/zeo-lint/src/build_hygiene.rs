//! L5 preview: build hygiene (host-layout SOW 02).
//!
//! Repository checks, from the tracked file list:
//! - a root `Makefile` with `build`, `verify` and `clean` targets;
//! - a Rust workspace (root `Cargo.toml`) also tracks `Cargo.lock` and `rust-toolchain.toml`
//!   (or `rust-toolchain`).
//!
//! File check: a `build.rs` that writes files (`fs::write`, `File::create`, `create_dir`,
//! `fs::copy`, `OpenOptions`, `rename`) must derive its paths from `OUT_DIR`.

use std::{collections::BTreeSet, path::Path};

pub const REQUIRED_MAKE_TARGETS: [&str; 3] = ["build", "verify", "clean"];

/// Targets defined in a Makefile: `name:` at the start of a line, including `a b: deps`.
pub fn make_targets(source: &str) -> BTreeSet<String> {
    let mut targets = BTreeSet::new();
    for line in source.lines() {
        if line.starts_with(['\t', ' ', '#']) {
            continue;
        }
        let Some((names, rest)) = line.split_once(':') else {
            continue;
        };
        // Skip variable assignments such as `X := y` and `X ::= y`.
        if rest.starts_with('=') || rest.starts_with(":=") || names.contains('=') {
            continue;
        }
        for name in names.split_whitespace() {
            if !name.starts_with('.') && !name.contains('$') && !name.contains('%') {
                targets.insert(name.to_owned());
            }
        }
    }
    targets
}

pub fn missing_make_targets(source: &str) -> Vec<&'static str> {
    let targets = make_targets(source);
    REQUIRED_MAKE_TARGETS
        .into_iter()
        .filter(|target| !targets.contains(*target))
        .collect()
}

pub fn is_build_script(path: &Path) -> bool {
    path.file_name().is_some_and(|name| name == "build.rs")
}

/// A build script that writes files without using `OUT_DIR`. Returns the first writing line.
pub fn build_script_writes_outside_out_dir(source: &str) -> Option<usize> {
    if source.contains("OUT_DIR") {
        return None;
    }
    const WRITES: [&str; 8] = [
        "fs::write",
        "File::create",
        "create_dir",
        "fs::copy",
        "OpenOptions",
        "fs::rename",
        "std::fs::write",
        "write_all",
    ];
    source.lines().enumerate().find_map(|(index, line)| {
        let code = line.split("//").next().unwrap_or_default();
        WRITES
            .iter()
            .any(|call| code.contains(call))
            .then_some(index + 1)
    })
}

pub fn repository_findings(tracked: &BTreeSet<String>, makefile: Option<&str>) -> Vec<String> {
    let mut findings = Vec::new();
    match makefile {
        None => findings
            .push("Makefile: missing; L5 needs make build, make verify and make clean".to_owned()),
        Some(source) => {
            let missing = missing_make_targets(source);
            if !missing.is_empty() {
                findings.push(format!(
                    "Makefile: missing target(s) {}",
                    missing
                        .iter()
                        .map(|target| format!("make {target}"))
                        .collect::<Vec<_>>()
                        .join(", ")
                ));
            }
        }
    }
    if tracked.contains("Cargo.toml") {
        if !tracked.contains("Cargo.lock") {
            findings.push("Cargo.lock: not tracked for this Rust workspace".to_owned());
        }
        if !tracked.contains("rust-toolchain.toml") && !tracked.contains("rust-toolchain") {
            findings.push("rust-toolchain.toml: missing for this Rust workspace".to_owned());
        }
    }
    findings
}

#[cfg(test)]
mod tests {
    use super::*;

    fn set(names: &[&str]) -> BTreeSet<String> {
        names.iter().map(|name| (*name).to_owned()).collect()
    }

    #[test]
    fn make_targets_parse() {
        let source = "GO ?= go\nX := y\n.PHONY: build\nbuild verify: deps\n\t$(GO) build\nclean:\n%.o: %.c\n";
        assert_eq!(missing_make_targets(source), Vec::<&str>::new());
        assert_eq!(
            missing_make_targets("verify:\n\ttrue\n"),
            ["build", "clean"]
        );
        assert!(!make_targets("X := build\n").contains("X"));
    }

    #[test]
    fn repository_rules() {
        let ok = set(&[
            "Makefile",
            "Cargo.toml",
            "Cargo.lock",
            "rust-toolchain.toml",
        ]);
        assert!(repository_findings(&ok, Some("build:\nverify:\nclean:\n")).is_empty());
        let findings = repository_findings(&set(&["Cargo.toml"]), None);
        assert_eq!(findings.len(), 3);
        assert!(
            repository_findings(&set(&["go.mod"]), Some("build:\nverify:\nclean:\n")).is_empty()
        );
    }

    #[test]
    fn build_scripts() {
        let bad = "fn main() {\n    std::fs::write(\"gen.rs\", \"x\").unwrap();\n}\n";
        assert_eq!(build_script_writes_outside_out_dir(bad), Some(2));
        let good = "fn main() {\n    let out = std::env::var(\"OUT_DIR\").unwrap();\n    std::fs::write(format!(\"{out}/gen.rs\"), \"x\").unwrap();\n}\n";
        assert_eq!(build_script_writes_outside_out_dir(good), None);
        assert_eq!(
            build_script_writes_outside_out_dir(
                "fn main() { println!(\"cargo:rerun-if-changed=x\"); }"
            ),
            None
        );
        assert!(is_build_script(Path::new("crates/x/build.rs")));
    }
}
