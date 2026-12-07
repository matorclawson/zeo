use std::{collections::HashSet, io};
use tree_sitter::{Node, Parser};

use crate::sensitive_flags::{is_sensitive, option_literal, Finding};

pub struct GoFlags(Parser);

impl GoFlags {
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
        let imports = Imports::from_nodes(&nodes, source);
        let mut findings = hand_written(&nodes, &imports, source);
        findings.extend(urfave_flags(&nodes, &imports, source));
        findings.extend(kingpin_flags(&nodes, &imports, source));
        if !imports.flag.is_empty() || imports.cobra {
            findings.extend(self.flag_sets(&nodes, &imports, source));
        }
        findings.sort_by_key(|finding| finding.line);
        Ok(findings)
    }

    fn flag_sets(&self, nodes: &[Node<'_>], imports: &Imports<'_>, source: &str) -> Vec<Finding> {
        let mut findings = Vec::new();
        for &node in nodes {
            let Some((receiver, method)) = selector_call(node, source) else {
                continue;
            };
            let Some(index) = flag_name_index(method) else {
                continue;
            };
            let Some(argument) = node
                .child_by_field_name("arguments")
                .and_then(|args| arguments(args).nth(index))
            else {
                continue;
            };
            let Some(name) = string_literal(argument, source).filter(|name| is_sensitive(name))
            else {
                continue;
            };
            let known_receiver = imports.is_flag_set(receiver, source)
                || receiver.kind() == "identifier"
                    && declared_flag_set(receiver, nodes, imports, source);
            if known_receiver {
                findings.push(Finding::option(argument.start_position().row + 1, name));
            }
        }
        findings
    }
}

fn finding(node: Node<'_>, name: &str) -> Finding {
    Finding::option(node.start_position().row + 1, name)
}

/// kingpin: `app.Flag("token", help)...String()`. Every flag takes a value unless its chain
/// ends in a boolean or counter type.
fn kingpin_flags(nodes: &[Node<'_>], imports: &Imports<'_>, source: &str) -> Vec<Finding> {
    if !imports.kingpin {
        return Vec::new();
    }
    let mut findings = Vec::new();
    for &node in nodes {
        if !matches!(selector_call(node, source), Some((_, "Flag"))) {
            continue;
        }
        let Some(name) = node
            .child_by_field_name("arguments")
            .and_then(|args| arguments(args).next())
            .filter(|name| string_literal(*name, source).is_some_and(is_sensitive))
        else {
            continue;
        };
        // Walk up the method chain: call -> selector -> call -> ...
        let mut switch = false;
        let mut current = node;
        while let Some(selector) = current
            .parent()
            .filter(|parent| parent.kind() == "selector_expression")
        {
            let Some(call) = selector
                .parent()
                .filter(|parent| parent.kind() == "call_expression")
            else {
                break;
            };
            let method = selector
                .child_by_field_name("field")
                .map_or("", |field| &source[field.byte_range()]);
            switch |= matches!(
                method,
                "Bool" | "BoolVar" | "BoolList" | "Counter" | "CounterVar" | "NegatableBool"
            );
            current = call;
        }
        if !switch {
            findings.push(finding(
                name,
                string_literal(name, source).unwrap_or_default(),
            ));
        }
    }
    findings
}

/// Hand-written parsers: an option literal as a `case` label, on either side of `==` or `!=`,
/// or as the prefix in `strings.HasPrefix`, `TrimPrefix` or `CutPrefix`.
fn hand_written(nodes: &[Node<'_>], imports: &Imports<'_>, source: &str) -> Vec<Finding> {
    let option = |node: Node<'_>| {
        string_literal(node, source)
            .and_then(option_literal)
            .filter(|name| is_sensitive(name))
    };
    let mut findings = Vec::new();
    for &node in nodes {
        let candidates: Vec<Node<'_>> = match node.kind() {
            "expression_case" => node
                .child_by_field_name("value")
                .map(|values| arguments(values).collect())
                .unwrap_or_default(),
            "binary_expression"
                if node
                    .child_by_field_name("operator")
                    .is_some_and(|operator| matches!(operator.kind(), "==" | "!=")) =>
            {
                ["left", "right"]
                    .iter()
                    .filter_map(|field| node.child_by_field_name(field))
                    .collect()
            }
            _ => match selector_call(node, source) {
                Some((receiver, "HasPrefix" | "TrimPrefix" | "CutPrefix"))
                    if receiver.kind() == "identifier"
                        && imports.strings.contains(&source[receiver.byte_range()]) =>
                {
                    node.child_by_field_name("arguments")
                        .and_then(|args| arguments(args).nth(1))
                        .into_iter()
                        .collect()
                }
                _ => Vec::new(),
            },
        };
        for candidate in candidates {
            if let Some(name) = option(candidate) {
                findings.push(finding(candidate, name));
            }
        }
    }
    findings
}

/// urfave/cli: a value flag literal such as `&cli.StringFlag{Name: "token", Aliases: []string{..}}`.
/// Every `*Flag` type takes a value except the boolean ones.
fn urfave_flags(nodes: &[Node<'_>], imports: &Imports<'_>, source: &str) -> Vec<Finding> {
    let mut findings = Vec::new();
    for &node in nodes
        .iter()
        .filter(|node| node.kind() == "composite_literal")
    {
        let Some(kind) = node.child_by_field_name("type") else {
            continue;
        };
        if kind.kind() != "qualified_type" {
            continue;
        }
        let package = kind
            .child_by_field_name("package")
            .map(|package| &source[package.byte_range()]);
        let type_name = kind
            .child_by_field_name("name")
            .map_or("", |name| &source[name.byte_range()]);
        if !package.is_some_and(|package| imports.urfave.contains(package))
            || !type_name.ends_with("Flag")
            || type_name.starts_with("Bool")
        {
            continue;
        }
        let Some(body) = node.child_by_field_name("body") else {
            continue;
        };
        let mut names = Vec::new();
        for element in arguments(body).filter(|element| element.kind() == "keyed_element") {
            let key = element
                .child_by_field_name("key")
                .map_or("", |key| source[key.byte_range()].trim());
            let Some(value) = element
                .child_by_field_name("value")
                .and_then(|value| value.named_child(0))
            else {
                continue;
            };
            match key {
                "Name" => names.push(value),
                "Aliases" if value.kind() == "composite_literal" => {
                    if let Some(list) = value.child_by_field_name("body") {
                        names.extend(arguments(list).filter_map(|item| item.named_child(0)));
                    }
                }
                _ => {}
            }
        }
        for name in names {
            if let Some(text) = string_literal(name, source).filter(|text| is_sensitive(text)) {
                findings.push(finding(name, text));
            }
        }
    }
    findings
}

pub(crate) fn descendants(root: Node<'_>) -> Vec<Node<'_>> {
    let mut nodes = Vec::new();
    let mut cursor = root.walk();
    loop {
        nodes.push(cursor.node());
        if cursor.goto_first_child() {
            continue;
        }
        while !cursor.goto_next_sibling() {
            if !cursor.goto_parent() {
                return nodes;
            }
        }
    }
}

pub(crate) fn arguments(node: Node<'_>) -> impl Iterator<Item = Node<'_>> {
    (0..node.named_child_count())
        .filter_map(move |index| node.named_child(index))
        .filter(|child| !child.is_extra())
}

pub(crate) fn string_literal<'source>(
    node: Node<'_>,
    source: &'source str,
) -> Option<&'source str> {
    let value = &source[node.byte_range()];
    match node.kind() {
        "interpreted_string_literal" => value.strip_prefix('"')?.strip_suffix('"'),
        "raw_string_literal" => value.strip_prefix('`')?.strip_suffix('`'),
        _ => None,
    }
}

pub(crate) fn selector_call<'tree, 'source>(
    node: Node<'tree>,
    source: &'source str,
) -> Option<(Node<'tree>, &'source str)> {
    if node.kind() != "call_expression" {
        return None;
    }
    let function = node.child_by_field_name("function")?;
    if function.kind() != "selector_expression" {
        return None;
    }
    let receiver = function.child_by_field_name("operand")?;
    let method = function.child_by_field_name("field")?;
    Some((receiver, &source[method.byte_range()]))
}

#[derive(Default)]
struct Imports<'source> {
    flag: HashSet<&'source str>,
    cobra: bool,
    strings: HashSet<&'source str>,
    urfave: HashSet<&'source str>,
    kingpin: bool,
}

impl<'source> Imports<'source> {
    fn from_nodes(nodes: &[Node<'_>], source: &'source str) -> Self {
        let mut imports = Self::default();
        for &node in nodes.iter().filter(|node| node.kind() == "import_spec") {
            let Some(path) = node
                .child_by_field_name("path")
                .and_then(|path| string_literal(path, source))
            else {
                continue;
            };
            let name = node.child_by_field_name("name").map_or_else(
                || path.rsplit('/').next().unwrap_or(path),
                |alias| &source[alias.byte_range()],
            );
            match path {
                "flag" | "github.com/spf13/pflag" if !matches!(name, "_" | ".") => {
                    imports.flag.insert(name);
                }
                "github.com/spf13/cobra" if name != "_" => imports.cobra = true,
                "gopkg.in/alecthomas/kingpin.v2"
                | "github.com/alecthomas/kingpin/v2"
                | "github.com/alecthomas/kingpin"
                    if name != "_" =>
                {
                    imports.kingpin = true;
                }
                "strings" if !matches!(name, "_" | ".") => {
                    imports.strings.insert(name);
                }
                "github.com/urfave/cli"
                | "github.com/urfave/cli/v2"
                | "github.com/urfave/cli/v3"
                    if !matches!(name, "_" | ".") =>
                {
                    // The v2 and v3 module paths still name the package cli.
                    let name =
                        if name.starts_with('v') && node.child_by_field_name("name").is_none() {
                            "cli"
                        } else {
                            name
                        };
                    imports.urfave.insert(name);
                }
                _ => {}
            }
        }
        imports
    }

    fn is_flag_set(&self, node: Node<'_>, source: &str) -> bool {
        if node.kind() == "identifier" {
            return self.flag.contains(&source[node.byte_range()]);
        }
        if let Some((receiver, method)) = selector_call(node, source) {
            if method == "NewFlagSet" {
                return self.flag.contains(&source[receiver.byte_range()]);
            }
            return self.cobra && matches!(method, "Flags" | "PersistentFlags" | "LocalFlags");
        }
        node.kind() == "selector_expression"
            && node
                .child_by_field_name("operand")
                .is_some_and(|operand| self.flag.contains(&source[operand.byte_range()]))
            && node
                .child_by_field_name("field")
                .is_some_and(|field| &source[field.byte_range()] == "CommandLine")
    }
}

fn declared_flag_set(
    receiver: Node<'_>,
    nodes: &[Node<'_>],
    imports: &Imports<'_>,
    source: &str,
) -> bool {
    let name = &source[receiver.byte_range()];
    for &node in nodes.iter().rev() {
        if node.start_byte() >= receiver.start_byte() {
            continue;
        }
        let (names, values) = match node.kind() {
            "short_var_declaration" | "assignment_statement" => (
                node.child_by_field_name("left"),
                node.child_by_field_name("right"),
            ),
            "var_spec" => (Some(node), node.child_by_field_name("value")),
            _ => continue,
        };
        let Some(scope) = lexical_scope(node) else {
            continue;
        };
        if receiver.end_byte() > scope.end_byte() {
            continue;
        }
        let Some(names) = names else {
            continue;
        };
        for (index, binding) in arguments(names)
            .take_while(|binding| binding.kind() == "identifier")
            .enumerate()
        {
            if &source[binding.byte_range()] == name {
                return values
                    .and_then(|value_list| arguments(value_list).nth(index))
                    .is_some_and(|value| imports.is_flag_set(value, source));
            }
        }
    }
    false
}

fn lexical_scope(mut node: Node<'_>) -> Option<Node<'_>> {
    while let Some(parent) = node.parent() {
        if matches!(
            parent.kind(),
            "block"
                | "if_statement"
                | "for_statement"
                | "expression_switch_statement"
                | "type_switch_statement"
                | "expression_case"
                | "type_case"
                | "communication_case"
                | "default_case"
                | "source_file"
        ) {
            return Some(parent);
        }
        node = parent;
    }
    None
}

fn flag_name_index(method: &str) -> Option<usize> {
    let method = method.strip_suffix('P').unwrap_or(method);
    match method {
        "Var" | "TextVar" => return Some(1),
        "Func" => return Some(0),
        _ => {}
    }
    let (kind, index) = if let Some(kind) = method.strip_suffix("Var") {
        (kind, 1)
    } else {
        (method, 0)
    };
    match kind {
        "String" | "StringArray" | "StringSlice" | "StringToString" | "StringToInt"
        | "StringToInt64" | "Int" | "Int8" | "Int16" | "Int32" | "Int64" | "IntSlice"
        | "Int32Slice" | "Int64Slice" | "Uint" | "Uint8" | "Uint16" | "Uint32" | "Uint64"
        | "UintSlice" | "BytesHex" | "BytesBase64" => Some(index),
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn checks_value_flags_at_their_declaration() -> io::Result<()> {
        let source = r#"package main
import (
    cli "flag"
    p "github.com/spf13/pflag"
    "github.com/spf13/cobra"
)
func wire(cmd *cobra.Command, other printer) {
    cli.String("auth-token", "", "")
    cli.CommandLine.String("secret", "", "")
    flags := cli.NewFlagSet("example", cli.ContinueOnError)
    flags.StringVar(
        password, // argument comments do not affect the name position
        "password", "", "",
    )
    flags.Int("pairing-code", 0, "")
    p.StringP(`api-key`, "k", "", "")
    var opts = cmd.PersistentFlags()
    opts.String("recovery-code", "", "")
    cmd.Flags().String("otp", "", "")
    cli.Var(secret, "passphrase", "")
    cli.TextVar(secret, "refresh-token", value, "")
    cli.String("token-file", "", "")
    cli.Bool("token-stdin", false, "")
    cli.Int("exit-code", 0, "")
    other.String("access-key", "", "")
    {
        flags := other
        flags.String("unrelated-token", "", "")
    }
    flags.String("enrollment-code", "", "")
    // cli.String("comment-token", "", "")
}
func another(other printer) {
    flags := other
    flags.String("unrelated-token", "", "")
}
"#;
        let mut lint = GoFlags::new()?;
        let findings: Vec<_> = lint
            .check(source)?
            .into_iter()
            .map(|finding| (finding.line, finding.name))
            .collect();
        assert_eq!(
            findings
                .iter()
                .map(|(line, name)| (*line, name.as_str()))
                .collect::<Vec<_>>(),
            [
                (8, "auth-token"),
                (9, "secret"),
                (13, "password"),
                (15, "pairing-code"),
                (16, "api-key"),
                (18, "recovery-code"),
                (19, "otp"),
                (20, "passphrase"),
                (21, "refresh-token"),
                (30, "enrollment-code"),
            ]
        );
        Ok(())
    }

    #[test]
    fn unrelated_packages_do_not_become_flag_apis() -> io::Result<()> {
        let mut lint = GoFlags::new()?;
        let source = r#"package main
import flag "example.com/format"
func main() { flag.String("secret", "", "") }
"#;
        assert!(lint.check(source)?.is_empty());
        assert!(lint.check("package main\nfunc main(").is_err());
        Ok(())
    }

    #[test]
    fn checks_hand_written_parsers_and_urfave_flags() -> io::Result<()> {
        let source = r#"package main
import (
    "os"
    str "strings"
    "github.com/urfave/cli/v2"
)
func parse() {
    for _, arg := range os.Args[1:] {
        switch arg {
        case "--token", "-v":
        case "--verbose":
        }
        if arg == "--password" || "-pin" != arg {}
        if str.HasPrefix(arg, "--api-key=") {}
        if v, ok := str.CutPrefix(arg, "--otp="); ok { _ = v }
        if arg == "--token-file" || arg == "--exit-code" {}
        println("pass --secret on stdin")
    }
}
var flags = []cli.Flag{
    &cli.StringFlag{Name: "auth-token", Aliases: []string{"t", "access-key"}},
    &cli.BoolFlag{Name: "show-secret"},
    &cli.StringFlag{Name: "password-file"},
}
"#;
        let mut lint = GoFlags::new()?;
        let findings: Vec<_> = lint
            .check(source)?
            .into_iter()
            .map(|finding| (finding.line, finding.name))
            .collect();
        assert_eq!(
            findings
                .iter()
                .map(|(line, name)| (*line, name.as_str()))
                .collect::<Vec<_>>(),
            [
                (10, "token"),
                (13, "password"),
                (13, "pin"),
                (14, "api-key"),
                (15, "otp"),
                (21, "auth-token"),
                (21, "access-key"),
            ]
        );
        Ok(())
    }

    #[test]
    fn checks_kingpin_flags() -> io::Result<()> {
        let source = r#"package main
import "gopkg.in/alecthomas/kingpin.v2"
var (
    app    = kingpin.New("x", "")
    token  = app.Flag("token", "").Envar("TOKEN").String()
    show   = app.Flag("show-secret", "").Bool()
    verb   = app.Flag("verbose", "").Short('v').Counter()
    pin    = kingpin.Flag("pin", "").Required().Int()
    keyFile = app.Flag("api-key-file", "").ExistingFile()
)
"#;
        let mut lint = GoFlags::new()?;
        let findings: Vec<_> = lint
            .check(source)?
            .into_iter()
            .map(|finding| (finding.line, finding.name))
            .collect();
        assert_eq!(
            findings
                .iter()
                .map(|(line, name)| (*line, name.as_str()))
                .collect::<Vec<_>>(),
            [(5, "token"), (8, "pin")]
        );
        let other = "package main\nfunc f(app x) { app.Flag(\"token\", \"\").String() }\n";
        assert!(lint.check(other)?.is_empty());
        Ok(())
    }
}
