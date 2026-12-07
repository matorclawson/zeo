//! L4 preview: the Go path rule (host-layout SOW 02), until each Go tool is ported to Rust.
//!
//! The same paths L3 forbids in Rust: `os.TempDir`, `os.UserHomeDir`, `os.UserCacheDir`,
//! `os.UserConfigDir`, reading `HOME` or `TMPDIR` from the environment, and `os.CreateTemp` /
//! `os.MkdirTemp` (and the `io/ioutil` forms) with an empty directory or `os.TempDir()`.
//! Implemented on the tree-sitter Go parser already used for L7, so no golangci-lint pin is
//! needed. Import aliases are followed.

use std::{collections::HashMap, io};
use tree_sitter::{Node, Parser};

use crate::go_flags::{arguments, descendants, selector_call, string_literal};

pub struct Finding {
    pub line: usize,
    pub call: String,
}

#[derive(Clone, Copy, PartialEq)]
enum Package {
    Os,
    Ioutil,
}

pub struct GoPaths(Parser);

impl GoPaths {
    pub fn new() -> io::Result<Self> {
        let mut parser = Parser::new();
        parser
            .set_language(&tree_sitter_go::LANGUAGE.into())
            .map_err(io::Error::other)?;
        Ok(Self(parser))
    }

    pub fn check(&mut self, source: &str) -> io::Result<Vec<Finding>> {
        let tree = self
            .0
            .parse(source, None)
            .ok_or_else(|| io::Error::other("could not parse Go source"))?;
        let root = tree.root_node();
        if root.has_error() {
            return Err(io::Error::other("could not parse Go source"));
        }
        let nodes = descendants(root);
        let packages = imports(&nodes, source);
        if packages.is_empty() {
            return Ok(Vec::new());
        }
        let package_of = |node: Node<'_>| {
            (node.kind() == "identifier")
                .then(|| packages.get(&source[node.byte_range()]).copied())
                .flatten()
        };
        let is_os_temp_dir = |node: Node<'_>| {
            selector_call(node, source).is_some_and(|(receiver, method)| {
                package_of(receiver) == Some(Package::Os) && method == "TempDir"
            })
        };

        let mut findings = Vec::new();
        for &node in &nodes {
            let Some((receiver, method)) = selector_call(node, source) else {
                continue;
            };
            let Some(package) = package_of(receiver) else {
                continue;
            };
            let first_argument = node
                .child_by_field_name("arguments")
                .and_then(|args| arguments(args).next());
            let forbidden = match (package, method) {
                (Package::Os, "TempDir" | "UserHomeDir" | "UserCacheDir" | "UserConfigDir") => true,
                (Package::Os, "Getenv" | "LookupEnv") => first_argument
                    .and_then(|argument| string_literal(argument, source))
                    .is_some_and(|name| matches!(name, "HOME" | "TMPDIR")),
                (Package::Os, "CreateTemp" | "MkdirTemp")
                | (Package::Ioutil, "TempFile" | "TempDir") => first_argument.is_some_and(|dir| {
                    string_literal(dir, source) == Some("") || is_os_temp_dir(dir)
                }),
                _ => false,
            };
            if forbidden {
                let name = &source[receiver.byte_range()];
                findings.push(Finding {
                    line: node.start_position().row + 1,
                    call: format!("{name}.{method}"),
                });
            }
        }
        Ok(findings)
    }
}

fn imports<'source>(nodes: &[Node<'_>], source: &'source str) -> HashMap<&'source str, Package> {
    let mut packages = HashMap::new();
    for &node in nodes.iter().filter(|node| node.kind() == "import_spec") {
        let Some(path) = node
            .child_by_field_name("path")
            .and_then(|path| string_literal(path, source))
        else {
            continue;
        };
        let package = match path {
            "os" => Package::Os,
            "io/ioutil" => Package::Ioutil,
            _ => continue,
        };
        let name = node.child_by_field_name("name").map_or_else(
            || path.rsplit('/').next().unwrap_or(path),
            |alias| &source[alias.byte_range()],
        );
        if !matches!(name, "_" | ".") {
            packages.insert(name, package);
        }
    }
    packages
}

#[cfg(test)]
mod tests {
    use super::*;

    fn calls(source: &str) -> Vec<String> {
        GoPaths::new()
            .unwrap()
            .check(source)
            .unwrap()
            .into_iter()
            .map(|finding| format!("{}:{}", finding.line, finding.call))
            .collect()
    }

    #[test]
    fn forbidden_calls() {
        let source = r#"package p

import (
	"io/ioutil"
	sys "os"
)

func f(root string) {
	_ = sys.TempDir()
	_, _ = sys.UserHomeDir()
	_ = sys.Getenv("HOME")
	_, _ = sys.CreateTemp("", "x")
	_, _ = sys.MkdirTemp(sys.TempDir(), "x")
	_, _ = ioutil.TempDir("", "x")
}
"#;
        assert_eq!(
            calls(source),
            [
                "9:sys.TempDir",
                "10:sys.UserHomeDir",
                "11:sys.Getenv",
                "12:sys.CreateTemp",
                "13:sys.MkdirTemp",
                "13:sys.TempDir",
                "14:ioutil.TempDir"
            ]
        );
    }

    #[test]
    fn permitted_calls() {
        let source = r#"package p

import (
	"os"
	"path/filepath"
)

func f(root string) {
	_, _ = os.MkdirTemp(filepath.Join(root, "tmp"), "x")
	_ = os.Getenv("ZEO_ROOT")
	_, _ = os.Getwd()
}
"#;
        assert!(calls(source).is_empty());
        assert!(calls("package p\n\nfunc TempDir() string { return \"\" }\n").is_empty());
    }
}
