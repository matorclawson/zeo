use std::io;
use syn::{
    punctuated::Punctuated, spanned::Spanned, visit::Visit, BinOp, Expr, ExprBinary, ExprLit,
    ExprMethodCall, Field, Lit, LitStr, Meta, Pat, Token, Type,
};

use crate::sensitive_flags::{is_sensitive, option_literal, Finding};

/// L7 for Rust: clap derive fields, clap builder chains rooted at `Arg::new`, and hand-written
/// parsers that compare arguments with an option literal (`"--token"` in a match arm, `==`,
/// `strip_prefix` or `starts_with`).
pub fn check(source: &str) -> io::Result<Vec<Finding>> {
    let file = syn::parse_file(source).map_err(io::Error::other)?;
    let mut arguments = Arguments::default();
    arguments.visit_file(&file);
    arguments.findings.sort_by_key(|finding| finding.line);
    Ok(arguments.findings)
}

#[derive(Default)]
struct Arguments {
    findings: Vec<Finding>,
}

impl Arguments {
    fn literal_option(&mut self, literal: &LitStr) {
        let text = literal.value();
        if let Some(name) = option_literal(&text).filter(|name| is_sensitive(name)) {
            self.findings.push(Finding {
                line: literal.span().start().line,
                name: name.to_owned(),
            });
        }
    }

    fn compared_option(&mut self, expression: &Expr) {
        let mut expression = expression;
        while let Expr::Reference(reference) = expression {
            expression = &reference.expr;
        }
        if let Expr::Lit(ExprLit {
            lit: Lit::Str(literal),
            ..
        }) = expression
        {
            self.literal_option(literal);
        }
    }

    /// A clap builder chain `Arg::new(id).long(..)...`. Returns false when `call` is not one.
    fn builder_chain(&mut self, call: &ExprMethodCall) -> bool {
        let mut calls = vec![call];
        let mut root = &*call.receiver;
        while let Expr::MethodCall(inner) = root {
            calls.push(inner);
            root = &inner.receiver;
        }
        let Expr::Call(constructor) = root else {
            return false;
        };
        let Expr::Path(function) = &*constructor.func else {
            return false;
        };
        let segments: Vec<_> = function
            .path
            .segments
            .iter()
            .map(|segment| segment.ident.to_string())
            .collect();
        if !segments.ends_with(&["Arg".to_owned(), "new".to_owned()]) {
            return false;
        }
        calls.reverse();
        let id = constructor.args.first().and_then(string_literal);
        let mut sensitive = id.as_ref().is_some_and(|id| is_sensitive(&id.value()));
        let mut takes_value = true;
        let mut names = Vec::new();
        for call in &calls {
            let method = call.method.to_string();
            let first = call.args.first();
            match method.as_str() {
                "long" | "alias" | "visible_alias" => names.extend(first.and_then(string_literal)),
                "aliases" | "visible_aliases" => {
                    if let Some(Expr::Array(array)) = first.map(strip_reference) {
                        names.extend(array.elems.iter().filter_map(string_literal));
                    }
                }
                "value_name" => {
                    sensitive |= first
                        .and_then(string_literal)
                        .is_some_and(|name| is_sensitive(&name.value()));
                }
                "action" => {
                    if let Some(Expr::Path(action)) = first {
                        takes_value =
                            !action.path.segments.last().is_some_and(|segment| {
                                is_switch_action(&segment.ident.to_string())
                            });
                    }
                }
                "num_args" => {
                    if let Some(Expr::Lit(ExprLit {
                        lit: Lit::Int(count),
                        ..
                    })) = first
                    {
                        takes_value = count.base10_digits() != "0";
                    }
                }
                _ => {}
            }
        }
        if takes_value {
            for name in names {
                let value = name.value();
                if !value.is_empty()
                    && !value.chars().any(char::is_control)
                    && (sensitive || is_sensitive(&value))
                {
                    self.findings.push(Finding {
                        line: name.span().start().line,
                        name: value,
                    });
                }
            }
        }
        for argument in constructor.args.iter() {
            self.visit_expr(argument);
        }
        for call in calls {
            for argument in call.args.iter() {
                self.visit_expr(argument);
            }
        }
        true
    }
}

fn strip_reference(expression: &Expr) -> &Expr {
    match expression {
        Expr::Reference(reference) => strip_reference(&reference.expr),
        _ => expression,
    }
}

fn string_literal(expression: &Expr) -> Option<LitStr> {
    match strip_reference(expression) {
        Expr::Lit(ExprLit {
            lit: Lit::Str(literal),
            ..
        }) => Some(literal.clone()),
        _ => None,
    }
}

fn is_switch_action(action: &str) -> bool {
    matches!(
        action,
        "SetTrue" | "SetFalse" | "Count" | "Help" | "HelpShort" | "HelpLong" | "Version"
    )
}

impl<'ast> Visit<'ast> for Arguments {
    fn visit_pat(&mut self, pattern: &'ast Pat) {
        if let Pat::Lit(ExprLit {
            lit: Lit::Str(literal),
            ..
        }) = pattern
        {
            self.literal_option(literal);
        }
        syn::visit::visit_pat(self, pattern);
    }

    fn visit_expr_binary(&mut self, binary: &'ast ExprBinary) {
        if matches!(binary.op, BinOp::Eq(_) | BinOp::Ne(_)) {
            self.compared_option(&binary.left);
            self.compared_option(&binary.right);
        }
        syn::visit::visit_expr_binary(self, binary);
    }

    fn visit_expr_method_call(&mut self, call: &'ast ExprMethodCall) {
        if self.builder_chain(call) {
            return;
        }
        if matches!(
            call.method.to_string().as_str(),
            "strip_prefix" | "starts_with" | "eq"
        ) {
            if let Some(argument) = call.args.first() {
                self.compared_option(argument);
            }
        }
        syn::visit::visit_expr_method_call(self, call);
    }

    fn visit_field(&mut self, field: &'ast Field) {
        let Some(ident) = &field.ident else {
            return;
        };
        let field_name = ident.to_string().replace('_', "-");
        let options: Vec<_> = field
            .attrs
            .iter()
            .filter(|attribute| {
                attribute.path().is_ident("arg") || attribute.path().is_ident("clap")
            })
            .filter_map(|attribute| {
                attribute
                    .parse_args_with(Punctuated::<Meta, Token![,]>::parse_terminated)
                    .ok()
            })
            .flatten()
            .collect();
        if !takes_value(field, &options) {
            return;
        }
        let takes_sensitive_value = is_sensitive(&field_name)
            || options.iter().any(|option| {
                option.path().is_ident("value_name")
                    && string_value(option).is_some_and(|name| is_sensitive(&name))
            });
        for option in &options {
            let path = option.path();
            let name = if path.is_ident("long") {
                match option {
                    Meta::Path(_) => Some(field_name.clone()),
                    _ => string_value(option),
                }
            } else if path.is_ident("alias") || path.is_ident("visible_alias") {
                string_value(option)
            } else {
                None
            };
            if let Some(name) = name.filter(|name| {
                !name.is_empty()
                    && !name.chars().any(char::is_control)
                    && (takes_sensitive_value || is_sensitive(name))
            }) {
                self.findings.push(Finding {
                    line: option.span().start().line,
                    name,
                });
            }
        }
    }
}

fn string_value(option: &Meta) -> Option<String> {
    let Meta::NameValue(value) = option else {
        return None;
    };
    let Expr::Lit(value) = &value.value else {
        return None;
    };
    match &value.lit {
        Lit::Str(value) => Some(value.value()),
        _ => None,
    }
}

fn takes_value(field: &Field, options: &[Meta]) -> bool {
    for option in options {
        let Meta::NameValue(option) = option else {
            continue;
        };
        if option.path.is_ident("action") {
            if let Expr::Path(action) = &option.value {
                if let Some(method) = action.path.segments.last() {
                    return !is_switch_action(&method.ident.to_string());
                }
            }
        }
    }
    !matches!(&field.ty, Type::Path(field_type) if field_type.path.is_ident("bool"))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn checks_clap_long_value_declarations() -> io::Result<()> {
        let source = r#"#[derive(clap::Parser)]
struct Options {
    #[arg(long)]
    enrollment_code: String,
    #[arg(long = "access-token")]
    credential: Option<String>,
    #[arg(long, alias = "otp")]
    auth: String,
    #[arg(long)]
    password_file: std::path::PathBuf,
    #[arg(long, action = clap::ArgAction::SetTrue)]
    show_secret: bool,
    #[arg(long, action = clap::ArgAction::Set)]
    secret_code: bool,
    #[arg(long)]
    exit_code: Option<i32>,
    #[arg(long = "value", value_name = "TOKEN")]
    credential_value: String,
}
"#;
        let findings = check(source)?;
        assert_eq!(
            findings
                .iter()
                .map(|finding| (finding.line, finding.name.as_str()))
                .collect::<Vec<_>>(),
            [
                (3, "enrollment-code"),
                (5, "access-token"),
                (7, "otp"),
                (13, "secret-code"),
                (17, "value"),
            ]
        );
        Ok(())
    }

    #[test]
    fn checks_clap_builder_chains() -> io::Result<()> {
        let source = r#"fn command() -> clap::Command {
    clap::Command::new("example")
        .arg(Arg::new("token").long("token"))
        .arg(
            clap::Arg::new("credential")
                .long("auth")
                .value_name("SECRET")
                .visible_alias("login"),
        )
        .arg(Arg::new("show").long("show-secret").action(ArgAction::SetTrue))
        .arg(Arg::new("pin").long("pin").num_args(0))
        .arg(Arg::new("password_file").long("password-file"))
        .arg(Arg::new("x").long("x").aliases(["api-key", "plain"]))
        .arg(Arg::new("exit").long("exit-code"))
}
"#;
        let findings = check(source)?;
        assert_eq!(
            findings
                .iter()
                .map(|finding| (finding.line, finding.name.as_str()))
                .collect::<Vec<_>>(),
            [(3, "token"), (6, "auth"), (8, "login"), (13, "api-key")]
        );
        Ok(())
    }

    #[test]
    fn checks_hand_written_parsers() -> io::Result<()> {
        let source = r#"fn parse(args: &[String]) {
    for arg in args {
        match arg.as_str() {
            "--token" | "--verbose" => {}
            "--otp" if true => {}
            _ => {}
        }
        if arg == "--password" {}
        if "-pin" != arg {}
        if let Some(value) = arg.strip_prefix("--api-key=") {}
        if arg.starts_with("--secret") {}
        if arg == "--token-file" {}
        if arg == "--exit-code" {}
        println!("pass --token on stdin");
        let help = "--token";
    }
}
"#;
        let findings = check(source)?;
        assert_eq!(
            findings
                .iter()
                .map(|finding| (finding.line, finding.name.as_str()))
                .collect::<Vec<_>>(),
            [
                (4, "token"),
                (5, "otp"),
                (8, "password"),
                (9, "pin"),
                (10, "api-key"),
                (11, "secret"),
            ]
        );
        Ok(())
    }
}
