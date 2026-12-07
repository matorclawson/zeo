pub struct Finding {
    pub line: usize,
    pub name: String,
    /// A positional argument rather than a named option.
    pub positional: bool,
}

impl Finding {
    pub fn option(line: usize, name: impl Into<String>) -> Self {
        Self {
            line,
            name: name.into(),
            positional: false,
        }
    }

    pub fn positional(line: usize, name: impl Into<String>) -> Self {
        Self {
            line,
            name: name.into(),
            positional: true,
        }
    }
}

/// The option a hand-written parser compares against: `--name`, `-name` or `--name=`, as
/// written in a match arm, an equality test or a prefix test. Returns the bare name.
pub fn option_literal(text: &str) -> Option<&str> {
    let name = text.strip_prefix("--").or_else(|| text.strip_prefix('-'))?;
    let name = name.strip_suffix('=').unwrap_or(name);
    (name.len() > 1 && !name.starts_with('-')).then_some(name)
}

/// A hand-written parser cannot show whether an option is a switch or takes a value, so a line,
/// or the line before it, may carry `zeo-lint: allow L7 <reason>` for a switch. A reason is
/// required.
pub fn allowed(source: &str, line: usize) -> bool {
    let marked = |text: &str| {
        text.split_once("zeo-lint: allow L7")
            .is_some_and(|(_, reason)| reason.trim().len() >= 3)
    };
    let mut lines = source.lines().skip(line.saturating_sub(2));
    let before = if line > 1 { lines.next() } else { None };
    before.is_some_and(marked) || lines.next().is_some_and(marked)
}

pub fn is_sensitive(name: &str) -> bool {
    if !name
        .bytes()
        .all(|byte| byte.is_ascii_alphanumeric() || matches!(byte, b'-' | b'_'))
    {
        return false;
    }
    let normalized = name.to_ascii_lowercase().replace('_', "-");
    let words: Vec<_> = normalized.split('-').collect();
    if matches!(
        words.last(),
        Some(&("file" | "path" | "stdin" | "clipboard" | "fd"))
    ) {
        return false;
    }
    if words.iter().any(|word| {
        matches!(
            *word,
            "secret" | "password" | "passphrase" | "token" | "otp" | "totp"
        )
    }) || normalized == "pin"
        || words
            .windows(2)
            .any(|pair| matches!(pair, ["api" | "private" | "secret" | "access", "key"]))
    {
        return true;
    }
    words.last() == Some(&"code")
        && !words.windows(2).any(|pair| {
            matches!(
                pair,
                [
                    "exit"
                        | "status"
                        | "error"
                        | "source"
                        | "http"
                        | "country"
                        | "region"
                        | "language"
                        | "postal",
                    "code"
                ]
            )
        })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn reads_option_literals_and_allow_markers() {
        assert_eq!(option_literal("--token"), Some("token"));
        assert_eq!(option_literal("--api-key="), Some("api-key"));
        assert_eq!(option_literal("-password"), Some("password"));
        assert_eq!(option_literal("-p"), None);
        assert_eq!(option_literal("---x"), None);
        assert_eq!(option_literal("token"), None);
        let source = "a\n// zeo-lint: allow L7 a switch, no value\nb\nc // zeo-lint: allow L7\n";
        assert!(allowed(source, 2));
        assert!(allowed(source, 3));
        assert!(!allowed(source, 1));
        assert!(!allowed(source, 4));
    }
}
