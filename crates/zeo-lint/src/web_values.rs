//! L7 web preview: a value marked as a code, token or secret renders only through the
//! shared copyable-value component, and that component carries its Copy and viewport test.
//!
//! A value is marked with the attribute `data-zeo-value="code|token|secret"`. The marker may
//! appear on a `CopyableValue` / `copyable-value` element, or anywhere inside the component's
//! own implementation file. Anywhere else it is a finding.

use std::path::Path;

pub const MARKER: &str = "data-zeo-value";

pub fn is_web_surface(path: &Path) -> bool {
    matches!(
        path.extension().and_then(|value| value.to_str()),
        Some("tsx" | "jsx" | "ts" | "js" | "html" | "vue" | "svelte" | "astro")
    )
}

fn normalized_stem(path: &Path) -> String {
    let name = path
        .file_name()
        .and_then(|value| value.to_str())
        .unwrap_or_default();
    let stem = name.split('.').next().unwrap_or_default();
    stem.chars()
        .filter(|ch| *ch != '-' && *ch != '_')
        .flat_map(char::to_lowercase)
        .collect()
}

fn is_test_file(path: &Path) -> bool {
    let name = path
        .file_name()
        .and_then(|value| value.to_str())
        .unwrap_or_default();
    name.contains(".test.") || name.contains(".spec.")
}

/// The component's implementation file (not its test).
pub fn is_component(path: &Path) -> bool {
    normalized_stem(path) == "copyablevalue" && !is_test_file(path)
}

pub fn is_component_test(path: &Path) -> bool {
    normalized_stem(path) == "copyablevalue" && is_test_file(path)
}

fn is_component_tag(tag: &str) -> bool {
    let tag: String = tag
        .rsplit('.')
        .next()
        .unwrap_or_default()
        .chars()
        .filter(|ch| *ch != '-' && *ch != '_')
        .flat_map(char::to_lowercase)
        .collect();
    tag == "copyablevalue"
}

pub struct Finding {
    pub line: usize,
    pub tag: String,
}

/// Markers outside the shared component, with the opening tag that carries them.
pub fn misplaced_markers(source: &str) -> Vec<Finding> {
    let mut findings = Vec::new();
    for (offset, _) in source.match_indices(MARKER) {
        let before = &source[..offset];
        let Some(open) = before.rfind('<') else {
            continue;
        };
        let tag: String = source[open + 1..]
            .chars()
            .take_while(|ch| ch.is_ascii_alphanumeric() || matches!(ch, '-' | '_' | '.' | ':'))
            .collect();
        // A closing tag or a `>` between the tag and the marker means the marker is not an
        // attribute of an element (for example a CSS selector or a string); still report it,
        // because the rule is that the marker lives only on the component.
        let attribute_of_tag = !tag.is_empty() && !before[open..].contains('>');
        if attribute_of_tag && is_component_tag(&tag) {
            continue;
        }
        findings.push(Finding {
            line: before.matches('\n').count() + 1,
            tag: if attribute_of_tag { tag } else { String::new() },
        });
    }
    findings
}

/// The component test must exercise the Copy button and both required viewport widths.
pub fn missing_test_requirements(source: &str) -> Vec<&'static str> {
    let mut missing = Vec::new();
    if !source.contains("Copy") {
        missing.push("the Copy button");
    }
    if !source.contains("Copied") {
        missing.push("the Copied confirmation");
    }
    if !source.contains("320") {
        missing.push("the 320 px viewport");
    }
    if !source.contains("1440") {
        missing.push("the 1440 px viewport");
    }
    missing
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn marker_on_component_passes() {
        let source = r#"<CopyableValue data-zeo-value="token" value={t} />"#;
        assert!(misplaced_markers(source).is_empty());
        let source = "<ui.CopyableValue\n  data-zeo-value=\"code\"\n/>";
        assert!(misplaced_markers(source).is_empty());
        assert!(
            misplaced_markers(r#"<copyable-value data-zeo-value="secret"></copyable-value>"#)
                .is_empty()
        );
    }

    #[test]
    fn marker_elsewhere_is_reported_with_line_and_tag() {
        let source = "<div>\n  <span className=\"code\" data-zeo-value=\"code\">{c}</span>\n</div>";
        let findings = misplaced_markers(source);
        assert_eq!(findings.len(), 1);
        assert_eq!(findings[0].line, 2);
        assert_eq!(findings[0].tag, "span");
    }

    #[test]
    fn marker_outside_a_tag_is_reported() {
        let findings = misplaced_markers("<style>[data-zeo-value] { color: red }</style>");
        assert_eq!(findings.len(), 1);
        assert_eq!(findings[0].tag, "");
    }

    #[test]
    fn component_and_test_names() {
        assert!(is_component(Path::new("web/src/ui/CopyableValue.tsx")));
        assert!(is_component(Path::new("web/copyable-value.svelte")));
        assert!(!is_component(Path::new("web/CopyableValue.test.tsx")));
        assert!(is_component_test(Path::new("web/copyable_value.spec.ts")));
        assert!(!is_component(Path::new("web/CopyableValueList.tsx")));
    }

    #[test]
    fn test_requirements() {
        assert!(missing_test_requirements(
            "click Copy; expect Copied; setViewport(320); setViewport(1440)"
        )
        .is_empty());
        assert_eq!(
            missing_test_requirements("click Copy; expect Copied; 320"),
            vec!["the 1440 px viewport"]
        );
    }
}
