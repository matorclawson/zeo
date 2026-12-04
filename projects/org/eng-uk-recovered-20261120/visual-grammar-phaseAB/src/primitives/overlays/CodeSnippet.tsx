// packages/animated-comic/src/primitives/overlays/CodeSnippet.tsx
//
// Phase B primitive 7/10 — `code-snippet`.
// Syntax-highlighted code on a warm-dark panel. `revealMode: line-by-line`
// types the code in a line at a time; `all` shows it whole and just fades in.
// The highlighter is a small dependency-free tokenizer — enough for the
// languages an arXiv/framework explainer actually shows.

import React from "react";
import {
  houseColors,
  houseFonts,
  boxStyle,
  overlayPhase,
} from "../../houseStyle";
import { OverlayFrame } from "./OverlayFrame";
import { sizeSpec } from "./overlayLayout";
import type { OverlayPrimitiveProps } from "./types";
import type { CodeSnippetSpec } from "./schema";

// ── Tiny tokenizer ────────────────────────────────────────────────────────────

type TokenKind = "keyword" | "string" | "number" | "comment" | "plain";

const KEYWORDS: Record<CodeSnippetSpec["language"], Set<string>> = {
  ts: new Set([
    "const", "let", "var", "function", "return", "if", "else", "for", "while",
    "import", "export", "from", "async", "await", "class", "new", "type",
    "interface", "extends", "of", "in", "default", "void", "as",
  ]),
  js: new Set([
    "const", "let", "var", "function", "return", "if", "else", "for", "while",
    "import", "export", "from", "async", "await", "class", "new", "of", "in",
    "default",
  ]),
  python: new Set([
    "def", "return", "if", "else", "elif", "for", "while", "import", "from",
    "class", "as", "with", "lambda", "None", "True", "False", "and", "or",
    "not", "in", "is", "yield",
  ]),
  bash: new Set([
    "if", "then", "fi", "for", "do", "done", "echo", "export", "function",
    "while", "case", "esac",
  ]),
  plain: new Set(),
};

const COMMENT_MARK: Record<CodeSnippetSpec["language"], string | null> = {
  ts: "//",
  js: "//",
  python: "#",
  bash: "#",
  plain: null,
};

function tokenizeLine(
  line: string,
  language: CodeSnippetSpec["language"],
): { text: string; kind: TokenKind }[] {
  const out: { text: string; kind: TokenKind }[] = [];
  const mark = COMMENT_MARK[language];

  // Split off a trailing comment (naive: first mark wins).
  let code = line;
  let comment = "";
  if (mark) {
    const idx = line.indexOf(mark);
    if (idx >= 0) {
      code = line.slice(0, idx);
      comment = line.slice(idx);
    }
  }

  // Tokenize the code part: strings | numbers | identifiers | other.
  const re = /("[^"]*"|'[^']*'|`[^`]*`)|(\b\d[\d_.]*\b)|([A-Za-z_]\w*)|(\s+|[^\s\w])/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(code)) !== null) {
    if (m[1]) out.push({ text: m[1], kind: "string" });
    else if (m[2]) out.push({ text: m[2], kind: "number" });
    else if (m[3])
      out.push({
        text: m[3],
        kind: KEYWORDS[language].has(m[3]) ? "keyword" : "plain",
      });
    else if (m[4]) out.push({ text: m[4], kind: "plain" });
  }
  if (comment) out.push({ text: comment, kind: "comment" });
  return out;
}

const TOKEN_COLOR: Record<TokenKind, string> = {
  keyword: houseColors.codeKeyword,
  string: houseColors.codeString,
  number: houseColors.codeNumber,
  comment: houseColors.codeComment,
  plain: houseColors.codeFg,
};

// ── Component ─────────────────────────────────────────────────────────────────

export const CodeSnippet: React.FC<
  OverlayPrimitiveProps<CodeSnippetSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  const { fontSize, maxWidth, pad } = sizeSpec(layout.size);
  const codeFontSize = Math.round(fontSize * 0.7);

  const lines = params.code.replace(/\n+$/, "").split("\n");
  const highlight = new Set(params.highlightLines ?? []);

  // line-by-line: how many lines are fully revealed, plus a partial typing
  // fraction for the current line.
  const totalUnits = lines.length;
  const cursorPos = params.revealMode === "all" ? totalUnits : phase.reveal * totalUnits;
  const fullLines = Math.floor(cursorPos);
  const partialFrac = cursorPos - fullLines;

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <pre
        style={{
          margin: 0,
          maxWidth,
          padding: `${pad}px ${pad + 4}px`,
          background: houseColors.codeBg,
          border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.md,
          boxShadow: boxStyle.shadow.card,
          fontFamily: houseFonts.mono,
          fontSize: codeFontSize,
          lineHeight: 1.55,
          overflow: "hidden",
        }}
      >
        {lines.map((line, i) => {
          const lineNo = i + 1;
          const revealed = params.revealMode === "all" || i < fullLines;
          const isCurrent = params.revealMode !== "all" && i === fullLines;
          if (!revealed && !isCurrent) {
            // Reserve height so the panel doesn't resize as lines arrive.
            return (
              <div key={i} style={{ visibility: "hidden" }}>
                {line || " "}
              </div>
            );
          }
          const tokens = tokenizeLine(line, params.language);
          const visibleChars = isCurrent
            ? Math.floor(partialFrac * Math.max(1, line.length))
            : line.length;
          let consumed = 0;
          return (
            <div
              key={i}
              style={{
                display: "flex",
                background: highlight.has(lineNo)
                  ? houseColors.codeLineHighlight
                  : "transparent",
                margin: `0 -${pad + 4}px`,
                padding: `0 ${pad + 4}px`,
              }}
            >
              <span
                style={{
                  color: houseColors.codeGutter,
                  width: Math.round(codeFontSize * 2),
                  flexShrink: 0,
                  userSelect: "none",
                  textAlign: "right",
                  marginRight: Math.round(codeFontSize * 0.9),
                }}
              >
                {lineNo}
              </span>
              <code style={{ color: houseColors.codeFg }}>
                {tokens.map((tok, ti) => {
                  const start = consumed;
                  consumed += tok.text.length;
                  const slice = isCurrent
                    ? tok.text.slice(0, Math.max(0, visibleChars - start))
                    : tok.text;
                  if (slice.length === 0) return null;
                  return (
                    <span key={ti} style={{ color: TOKEN_COLOR[tok.kind] }}>
                      {slice}
                    </span>
                  );
                })}
                {isCurrent && (
                  <span
                    style={{
                      color: houseColors.terminalCursor,
                      fontWeight: 700,
                    }}
                  >
                    ▌
                  </span>
                )}
              </code>
            </div>
          );
        })}
      </pre>
    </OverlayFrame>
  );
};
