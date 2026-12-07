use std::{collections::HashSet, io};
use tree_sitter::{Node, Parser};

use crate::sensitive_flags::{is_sensitive, Finding};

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
        if imports.flag.is_empty() && !imports.cobra {
            return Ok(Vec::new());
        }
        let mut findings = Vec::new();
        for &node in &nodes {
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
                    && declared_flag_set(receiver, &nodes, &imports, source);
            if known_receiver {
                findings.push(Finding {
                    line: argument.start_position().row + 1,
                    name: name.to_owned(),
                });
            }
        }
        Ok(findings)
    }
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
}
