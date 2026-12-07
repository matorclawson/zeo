use std::io;
use syn::{
    punctuated::Punctuated, spanned::Spanned, visit::Visit, Expr, Field, Lit, Meta, Token, Type,
};

use crate::sensitive_flags::{is_sensitive, Finding};

pub fn check(source: &str) -> io::Result<Vec<Finding>> {
    let file = syn::parse_file(source).map_err(io::Error::other)?;
    let mut arguments = Arguments::default();
    arguments.visit_file(&file);
    Ok(arguments.findings)
}

#[derive(Default)]
struct Arguments {
    findings: Vec<Finding>,
}

impl<'ast> Visit<'ast> for Arguments {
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
                    return !matches!(
                        method.ident.to_string().as_str(),
                        "SetTrue"
                            | "SetFalse"
                            | "Count"
                            | "Help"
                            | "HelpShort"
                            | "HelpLong"
                            | "Version"
                    );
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
}
