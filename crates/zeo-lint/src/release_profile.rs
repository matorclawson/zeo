//! L6 preview: reproducible release profile (host-layout SOW 02).
//!
//! A Rust workspace (root `Cargo.toml`) needs:
//! - `[profile.release]` with `codegen-units = 1`;
//! - a `make release` recipe that remaps source paths (`--remap-path-prefix`, or Cargo
//!   `trim-paths` once stable on the pinned toolchain) and sets `SOURCE_DATE_EPOCH`.

/// The value lines of a TOML table, up to the next table header.
fn table<'a>(source: &'a str, header: &str) -> Vec<&'a str> {
    let mut lines = Vec::new();
    let mut inside = false;
    for line in source.lines() {
        let trimmed = line.trim();
        if trimmed.starts_with('[') {
            inside = trimmed == header;
            continue;
        }
        if inside {
            lines.push(trimmed.split('#').next().unwrap_or_default().trim());
        }
    }
    lines
}

pub fn single_codegen_unit(cargo_toml: &str) -> bool {
    table(cargo_toml, "[profile.release]").iter().any(|line| {
        line.split_once('=')
            .is_some_and(|(key, value)| key.trim() == "codegen-units" && value.trim() == "1")
    })
}

/// The recipe of a Makefile target: the tab-indented lines after `target:`.
pub fn recipe(makefile: &str, target: &str) -> Option<String> {
    let mut lines = makefile.lines();
    while let Some(line) = lines.next() {
        let Some((names, rest)) = line.split_once(':') else {
            continue;
        };
        if line.starts_with(['\t', ' ', '#']) || rest.starts_with('=') {
            continue;
        }
        if names.split_whitespace().any(|name| name == target) {
            let body: Vec<_> = lines
                .by_ref()
                .take_while(|line| line.starts_with('\t') || line.trim().is_empty())
                .collect();
            return Some(body.join("\n"));
        }
    }
    None
}

/// The recipe plus the values of the Makefile variables it references (one level).
fn expanded_recipe(makefile: &str, target: &str) -> Option<String> {
    let mut text = recipe(makefile, target)?;
    let mut values = Vec::new();
    for (start, _) in text.match_indices("$(") {
        let Some(end) = text[start..].find(')') else {
            continue;
        };
        let name = &text[start + 2..start + end];
        for line in makefile.lines() {
            let Some((left, value)) = line.split_once('=') else {
                continue;
            };
            let left = left.trim_end_matches([':', '?', '+', ' ']);
            if left.trim() == name {
                values.push(value.to_owned());
            }
        }
    }
    for value in values {
        text.push('\n');
        text.push_str(&value);
    }
    Some(text)
}

pub fn findings(cargo_toml: Option<&str>, makefile: Option<&str>) -> Vec<String> {
    let Some(cargo_toml) = cargo_toml else {
        return Vec::new();
    };
    let mut findings = Vec::new();
    if !single_codegen_unit(cargo_toml) {
        findings.push("Cargo.toml: [profile.release] needs codegen-units = 1".to_owned());
    }
    match makefile.and_then(|makefile| expanded_recipe(makefile, "release")) {
        None => findings.push("Makefile: missing make release".to_owned()),
        Some(recipe) => {
            if !recipe.contains("--remap-path-prefix") && !recipe.contains("trim-paths") {
                findings.push("Makefile: make release does not remap source paths".to_owned());
            }
            if !recipe.contains("SOURCE_DATE_EPOCH") {
                findings.push("Makefile: make release does not set SOURCE_DATE_EPOCH".to_owned());
            }
        }
    }
    findings
}

#[cfg(test)]
mod tests {
    use super::*;

    const GOOD_MAKE: &str = "release:\n\tSOURCE_DATE_EPOCH=$(EPOCH) RUSTFLAGS=\"--remap-path-prefix=$(CURDIR)=/zeo\" cargo build --release\n";

    #[test]
    fn profile() {
        assert!(single_codegen_unit(
            "[profile.release]\ncodegen-units = 1 # one unit\n"
        ));
        assert!(!single_codegen_unit(
            "[profile.release]\nlto = true\n[profile.dev]\ncodegen-units = 1\n"
        ));
        assert!(!single_codegen_unit(
            "[profile.release]\ncodegen-units = 16\n"
        ));
    }

    #[test]
    fn rules() {
        let cargo = "[profile.release]\ncodegen-units = 1\n";
        assert!(findings(Some(cargo), Some(GOOD_MAKE)).is_empty());
        assert!(findings(None, None).is_empty());
        assert_eq!(findings(Some(""), None).len(), 2);
        let partial = "release:\n\tcargo build --release\nverify:\n\tSOURCE_DATE_EPOCH=1 --remap-path-prefix\n";
        assert_eq!(findings(Some(cargo), Some(partial)).len(), 2);
        let via_variable = "FLAGS := --remap-path-prefix=$(CURDIR)=/z\nrelease:\n\tSOURCE_DATE_EPOCH=1 RUSTFLAGS=\"$(FLAGS)\" cargo build\n";
        assert!(findings(Some(cargo), Some(via_variable)).is_empty());
    }
}
