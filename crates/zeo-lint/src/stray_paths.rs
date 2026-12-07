//! L2 preview: no stray paths. Scratch and state live under `$ZEO_ROOT`, never in the system
//! temporary directories or the home folder.
//!
//! Shell surfaces (scripts, Makefiles, hooks): literal `/tmp`, `/private/tmp` or `/var/folders`
//! paths, writes into `~/` or `$HOME` (redirect targets and `mkdir`, `touch`, `tee`, `cp`, `mv`,
//! `install`, `ln` arguments), and `mktemp` without `-p "$ZEO_ROOT/tmp"` (or a template under it).
//! Code (Go, Rust, Python, JavaScript, TypeScript): string literals naming `/tmp`, `/private/tmp`
//! or `/var/folders`.

/// A line, or the line before it, may carry `zeo-lint: allow L2 <reason>` when the code must
/// name a system directory, as the A2 audit does to inspect it. A reason is required.
fn allowed(lines: &[&str], index: usize) -> bool {
    let marked = |line: &str| {
        line.split_once("zeo-lint: allow L2")
            .is_some_and(|(_, reason)| reason.trim().len() >= 3)
    };
    marked(lines[index]) || (index > 0 && marked(lines[index - 1]))
}

// zeo-lint: allow L2 the rule names the directories it forbids
const SYSTEM_TEMP: [&str; 3] = ["/private/tmp", "/var/folders", "/tmp"];

pub struct Finding {
    pub line: usize,
    pub what: String,
}

fn names_system_temp(text: &str) -> Option<&'static str> {
    for (index, _) in text.match_indices('/') {
        let rest = &text[index..];
        let mut before = &text[..index];
        // A closing quote continues a path (`"$root"/tmp`); an opening one (`"/tmp`) does not.
        if let Some(quote) = before.chars().last().filter(|ch| matches!(ch, '"' | '\'')) {
            if before.matches(quote).count() % 2 == 0 {
                before = &before[..before.len() - 1];
            }
        }
        let preceded_by_path = before.chars().last().is_some_and(|ch| {
            ch.is_ascii_alphanumeric() || matches!(ch, '_' | '-' | '.' | '}' | '$')
        });
        if preceded_by_path {
            continue;
        }
        for temp in SYSTEM_TEMP {
            if let Some(after) = rest.strip_prefix(temp) {
                if after
                    .chars()
                    .next()
                    .is_none_or(|ch| !(ch.is_ascii_alphanumeric() || matches!(ch, '_' | '-' | '.')))
                {
                    return Some(temp);
                }
            }
        }
    }
    None
}

fn strip_shell_comment(line: &str) -> &str {
    let mut quote = None;
    let mut previous = ' ';
    for (index, ch) in line.char_indices() {
        match (quote, ch) {
            (None, '\'' | '"') => quote = Some(ch),
            (Some(open), _) if ch == open => quote = None,
            (None, '#') if previous.is_whitespace() => return &line[..index],
            _ => {}
        }
        previous = ch;
    }
    line
}

fn is_home(word: &str) -> bool {
    let word = word.trim_matches(['"', '\'']);
    word.starts_with("~/")
        || word == "~"
        || word.starts_with("$HOME")
        || word.starts_with("${HOME}")
}

fn under_zeo_tmp(word: &str) -> bool {
    let word = word.trim_matches(['"', '\'']);
    word.starts_with("$ZEO_ROOT/tmp") || word.starts_with("${ZEO_ROOT}/tmp")
}

fn shell_line(line: &str) -> Vec<String> {
    let mut found = Vec::new();
    let line = strip_shell_comment(line.trim_start().trim_start_matches(['@', '+', '-']));
    if line.trim().is_empty() {
        return found;
    }
    if let Some(temp) = names_system_temp(line) {
        found.push(format!("{temp} path"));
    }
    let words: Vec<_> = line
        .split(|ch: char| ch.is_whitespace() || ";|&()".contains(ch))
        .filter(|word| !word.is_empty())
        .collect();
    for (index, word) in words.iter().enumerate() {
        // Redirect targets: `> $HOME/x`, `>>~/x`, `2>$HOME/x`.
        let target = word.trim_start_matches(|ch: char| ch.is_ascii_digit() || ch == '&');
        if let Some(target) = target
            .strip_prefix(">>")
            .or_else(|| target.strip_prefix('>'))
        {
            let target = if target.is_empty() {
                words.get(index + 1).copied().unwrap_or_default()
            } else {
                target
            };
            if is_home(target) {
                found.push("write into the home folder".to_owned());
            }
        }
        let program = word.rsplit('/').next().unwrap_or_default();
        if matches!(
            program,
            "mkdir" | "touch" | "tee" | "cp" | "mv" | "install" | "ln"
        ) && words[index + 1..]
            .iter()
            .take_while(|arg| !arg.starts_with('>'))
            .any(|arg| is_home(arg))
        {
            found.push(format!("{program} into the home folder"));
        }
        if program == "mktemp" {
            let args = &words[index + 1..];
            let mut ok = false;
            for (position, arg) in args.iter().enumerate() {
                let value = if *arg == "-p" || *arg == "--tmpdir" {
                    args.get(position + 1).copied()
                } else {
                    arg.strip_prefix("--tmpdir=")
                        .or_else(|| arg.strip_prefix("-p"))
                        .filter(|value| !value.is_empty())
                        .or(Some(*arg))
                };
                if value.is_some_and(under_zeo_tmp) {
                    ok = true;
                }
            }
            if !ok {
                found.push("mktemp outside $ZEO_ROOT/tmp".to_owned());
            }
        }
    }
    found.dedup();
    found
}

pub fn check_shell(source: &str) -> Vec<Finding> {
    let mut findings = Vec::new();
    let lines: Vec<_> = source.lines().collect();
    for (index, line) in lines.iter().enumerate() {
        if (index == 0 && line.starts_with("#!")) || allowed(&lines, index) {
            continue;
        }
        for what in shell_line(line) {
            findings.push(Finding {
                line: index + 1,
                what,
            });
        }
    }
    findings
}

/// String literals in code that name a system temporary directory.
pub fn check_code(source: &str) -> Vec<Finding> {
    let mut findings = Vec::new();
    let lines: Vec<_> = source.lines().collect();
    for (index, line) in lines.iter().enumerate() {
        if allowed(&lines, index) {
            continue;
        }
        let trimmed = line.trim_start();
        if trimmed.starts_with("//") || trimmed.starts_with('#') || trimmed.starts_with('*') {
            continue;
        }
        for quote in ['"', '\'', '`'] {
            let parts: Vec<_> = line.split(quote).collect();
            for literal in parts.iter().skip(1).step_by(2) {
                if let Some(temp) = names_system_temp(literal) {
                    findings.push(Finding {
                        line: index + 1,
                        what: format!("{temp} path"),
                    });
                }
            }
        }
    }
    findings.dedup_by(|a, b| a.line == b.line && a.what == b.what);
    findings
}

#[cfg(test)]
mod tests {
    use super::*;

    fn whats(findings: Vec<Finding>) -> Vec<String> {
        findings.into_iter().map(|finding| finding.what).collect()
    }

    #[test]
    fn system_temp_paths_in_shell() {
        assert_eq!(whats(check_shell("cp x /tmp/y\n")), ["/tmp path"]);
        assert_eq!(
            whats(check_shell("ls /private/tmp\n")),
            ["/private/tmp path"]
        );
        assert_eq!(
            whats(check_shell("rm -rf /var/folders/ab/x\n")),
            ["/var/folders path"]
        );
        assert!(check_shell("cp x \"$ZEO_ROOT/tmp/y\"\n").is_empty());
        assert!(check_shell("ls /srv/zeo-gates/tmp\n").is_empty());
        assert!(check_shell("ls ./tmp /tmpfiles\n").is_empty());
        assert!(check_shell("ls \"$root\"/tmp/x\n").is_empty());
        assert_eq!(whats(check_shell("cp x \"/tmp/y\"\n")), ["/tmp path"]);
        assert!(check_shell("# scratch goes to /tmp in the old layout\n").is_empty());
        assert!(check_shell("#!/bin/sh\n").is_empty());
    }

    #[test]
    fn home_writes_in_shell() {
        assert_eq!(
            whats(check_shell("echo x > ~/.zeo\n")),
            ["write into the home folder"]
        );
        assert_eq!(
            whats(check_shell("echo x >>\"$HOME/log\"\n")),
            ["write into the home folder"]
        );
        assert_eq!(
            whats(check_shell("mkdir -p ${HOME}/cache\n")),
            ["mkdir into the home folder"]
        );
        assert!(check_shell("cat ~/.config/x\n").is_empty());
        assert!(check_shell("echo \"$HOME\"\n").is_empty());
    }

    #[test]
    fn mktemp_needs_zeo_root() {
        assert_eq!(
            whats(check_shell("d=$(mktemp -d)\n")),
            ["mktemp outside $ZEO_ROOT/tmp"]
        );
        assert!(check_shell("d=$(mktemp -d -p \"$ZEO_ROOT/tmp\")\n").is_empty());
        assert!(check_shell("d=$(mktemp -d \"$ZEO_ROOT/tmp/job.XXXX\")\n").is_empty());
        assert!(check_shell("d=$(mktemp --tmpdir=${ZEO_ROOT}/tmp)\n").is_empty());
    }

    #[test]
    fn allow_marker_needs_a_reason() {
        assert!(
            check_code("// zeo-lint: allow L2 the A2 audit inspects it\nlet p = \"/tmp\";\n")
                .is_empty()
        );
        assert!(check_shell("ls /tmp # zeo-lint: allow L2 audit reads it\n").is_empty());
        assert_eq!(
            check_code("// zeo-lint: allow L2\nlet p = \"/tmp\";\n").len(),
            1
        );
    }

    #[test]
    fn code_literals() {
        assert_eq!(whats(check_code("let p = \"/tmp/x\";\n")), ["/tmp path"]);
        assert_eq!(
            whats(check_code("dir := `/private/tmp`\n")),
            ["/private/tmp path"]
        );
        assert!(check_code("// do not use /tmp\n").is_empty());
        assert!(check_code("let p = root.join(\"tmp\");\n").is_empty());
    }
}
