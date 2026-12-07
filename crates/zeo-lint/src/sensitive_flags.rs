pub struct Finding {
    pub line: usize,
    pub name: String,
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
