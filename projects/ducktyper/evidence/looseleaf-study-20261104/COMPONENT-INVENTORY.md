# Every looseleaf registry entry: study disposition

Source4bdb647940e2fefb3cebb394f3bad25c766a27d2. KEEP is a proposal, not implementation. UI-kit mechanics are deferred host skins; pure editorial content is the first port.

| Entry | Registry kind | Proposed use | Why |
|---|---|---|---|
| looseleaf | registry:style | NOT_NEEDED | Do not import global resets, Tailwind4 directives or looseleaf palette; use the existing profrod-board theme and scoped opt-in styles. |
| looseleaf-blocks | registry:block | NOT_NEEDED | Registry umbrella for61dependencies, not a standalone teaching block; never install the whole style/application bundle. |
| looseleaf-theme | registry:theme | NOT_NEEDED | Do not import global resets, Tailwind4 directives or looseleaf palette; use the existing profrod-board theme and scoped opt-in styles. |
| font-kevin-sans | registry:theme | NOT_NEEDED | Do not import global resets, Tailwind4 directives or looseleaf palette; use the existing profrod-board theme and scoped opt-in styles. |
| font-ibm-plex-mono | registry:font | NOT_NEEDED | Kevin Sans is excluded from the Prof Rod theme; actual Fraunces and Routed Gothic source registrations apply. |
| utils | registry:lib | HOST_REFERENCE_ONLY | Use existing host utilities, highlighter and UI behavior; do not add a competing dependency stack. |
| chat-align | registry:lib | HOST_REFERENCE_ONLY | Use existing host utilities, highlighter and UI behavior; do not add a competing dependency stack. |
| code-highlight | registry:lib | HOST_REFERENCE_ONLY | Use existing host utilities, highlighter and UI behavior; do not add a competing dependency stack. |
| field-class | registry:lib | HOST_REFERENCE_ONLY | Use existing host utilities, highlighter and UI behavior; do not add a competing dependency stack. |
| ink | registry:lib | KEEP_EXTRACT_PURE_SUBSET | Useful seeded drawing/material geometry; strip DOM/context/cache mutation and map paint through theme contrast helpers. |
| ink-art | registry:lib | KEEP_UTILITY_SUBSET | Generic stroke/icon mechanics only, with MIT attribution; no copied character or Kevin Sans glyph art. |
| ink-doodles | registry:lib | REPLACE_ILLUSTRATIVE_PAYLOAD | Canonical cast/prop artifacts replace looseleaf illustrative identities; retain useful container mechanics only. |
| ink-grain-textures | registry:lib | KEEP_EXTRACT_PURE_SUBSET | Useful seeded drawing/material geometry; strip DOM/context/cache mutation and map paint through theme contrast helpers. |
| ink-icons | registry:lib | KEEP_UTILITY_SUBSET | Generic stroke/icon mechanics only, with MIT attribution; no copied character or Kevin Sans glyph art. |
| ink-mascots | registry:lib | REPLACE_ILLUSTRATIVE_PAYLOAD | Canonical cast/prop artifacts replace looseleaf illustrative identities; retain useful container mechanics only. |
| ink-paper | registry:lib | KEEP_EXTRACT_PURE_SUBSET | Useful seeded drawing/material geometry; strip DOM/context/cache mutation and map paint through theme contrast helpers. |
| ink-paper-textures | registry:lib | KEEP_EXTRACT_PURE_SUBSET | Useful seeded drawing/material geometry; strip DOM/context/cache mutation and map paint through theme contrast helpers. |
| ink-props | registry:lib | KEEP_EXTRACT_PURE_SUBSET | Useful seeded drawing/material geometry; strip DOM/context/cache mutation and map paint through theme contrast helpers. |
| ink-recipes | registry:lib | KEEP_EXTRACT_PURE_SUBSET | Useful seeded drawing/material geometry; strip DOM/context/cache mutation and map paint through theme contrast helpers. |
| ink-scenes | registry:lib | REPLACE_ILLUSTRATIVE_PAYLOAD | Canonical cast/prop artifacts replace looseleaf illustrative identities; retain useful container mechanics only. |
| ink-stickers | registry:lib | REPLACE_ILLUSTRATIVE_PAYLOAD | Canonical cast/prop artifacts replace looseleaf illustrative identities; retain useful container mechanics only. |
| menu-styles | registry:lib | HOST_REFERENCE_ONLY | Use existing host utilities, highlighter and UI behavior; do not add a competing dependency stack. |
| message-scroller-primitive | registry:lib | HOST_REFERENCE_ONLY | Use existing host utilities, highlighter and UI behavior; do not add a competing dependency stack. |
| sketch-export | registry:lib | NOT_NEEDED | Sketch/export tooling is outside the first reader/Remotion slice; preserve existing engine export and evidence paths. |
| use-form-reset | registry:hook | HOST_CLOCK_REFERENCE_ONLY | State, measurement, observers or motion belong in host clock adapters; not copied into pure components. |
| use-live-motion | registry:hook | HOST_CLOCK_REFERENCE_ONLY | State, measurement, observers or motion belong in host clock adapters; not copied into pure components. |
| use-mark-ink | registry:hook | HOST_CLOCK_REFERENCE_ONLY | State, measurement, observers or motion belong in host clock adapters; not copied into pure components. |
| use-mobile | registry:hook | HOST_CLOCK_REFERENCE_ONLY | State, measurement, observers or motion belong in host clock adapters; not copied into pure components. |
| use-paper-object | registry:hook | HOST_CLOCK_REFERENCE_ONLY | State, measurement, observers or motion belong in host clock adapters; not copied into pure components. |
| accordion | registry:ui | KEEP_UI_KIT_DEFER_HOST | Keyboard-accessible expansion of supplemental explanation. |
| alert-dialog | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing host confirmation semantics with a shared skin. |
| alert | registry:ui | KEEP_EDITORIAL | Inline teaching caveat with explicit information/warning/pitfall semantics. |
| annotate | registry:ui | KEEP_EDITORIAL | One public mark API over named text ranges: highlight, underline, circle, box, brackets and corrections. |
| arrow | registry:ui | KEEP_EDITORIAL | Anchor a margin explanation to an actual diagram or text target; geometry lives in the shared core. |
| aspect-ratio | registry:ui | KEEP_UI_KIT_DEFER_HOST | Pure layout helper; retain intrinsic geometry and do not squash drawn art. |
| asterisk | registry:ui | KEEP_EDITORIAL | Readable footnote and cross-reference markers without image-only text. |
| attachment | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing file status/permissions stay host-owned. |
| avatar | registry:ui | KEEP_UI_KIT_DEFER_HOST | Place an existing character/person asset with truthful identity and alt text. |
| badge | registry:ui | KEEP_EDITORIAL | Short source/status/topic labels; status words must be backed by supplied evidence. |
| boil | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional finite seeded outline phase only, controlled by the host clock; never jitter body text. |
| bookmark | registry:ui | KEEP_UI_KIT_DEFER_HOST | Reader-owned saved state; skin only, not storage logic. |
| bracket | registry:ui | KEEP_EDITORIAL | A reusable grouping mark for a passage or row set. |
| breadcrumb | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing navigation semantics, shared drawn separators. |
| bubble | registry:ui | KEEP_UI_KIT_DEFER_HOST | Dialogue container skin only; engine speaker/pose rules remain engine-owned. |
| button-group | registry:ui | KEEP_UI_KIT_DEFER_HOST | Shared seams and spacing without replacing form behavior. |
| button | registry:ui | KEEP_UI_KIT_DEFER_HOST | One consistent action skin on the consumer’s accessible button. |
| calendar | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing date-selection semantics; no new calendar or account workflow. |
| callout | registry:ui | KEEP_EDITORIAL | Reusable anchored margin note; narrow layouts keep the note in the reading flow. |
| card | registry:ui | KEEP_EDITORIAL | Common heading/body/footer composition for worked examples and small explanations. |
| carousel | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing carousel transport; do not hide required teaching behind an unhydrated slider. |
| chart | registry:ui | MERGE_INTO_EXISTING_CHART | Borrow finite ink mark treatments and missing features selectively into the existing visuals Chart/schema; do not port the second chart engine. |
| checkbox | registry:ui | KEEP_UI_KIT_DEFER_HOST | Retain native/Radix control semantics and draw a controlled checked state. |
| circled | registry:ui | KEEP_EDITORIAL | Circle or box a named term with explicit layout bounds and progress. |
| clipboard | registry:ui | KEEP_EDITORIAL | Worksheet/evidence holder geometry; reuse without wood/office palette defaults. |
| code-block | registry:ui | KEEP_EDITORIAL | Teaching-code frame, caption and annotations; keep existing host syntax highlighting and exact source. |
| collapsible | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host-controlled expandable details. |
| combobox | registry:ui | KEEP_UI_KIT_DEFER_HOST | Keep existing accessible search/selection logic. |
| command | registry:ui | KEEP_UI_KIT_DEFER_HOST | Keep existing keyboard palette semantics. |
| confetti | registry:ui | NOT_NEEDED | Decorative celebration is not needed for the first teaching system; no perpetual or fabricated-success decoration. |
| context-menu | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host-only pointer/keyboard menu, never required to read a figure. |
| corkboard | registry:ui | NOT_NEEDED | The canonical classroom chalkboard already owns the surface; do not ship a second corkboard identity. |
| date-picker | registry:ui | KEEP_UI_KIT_DEFER_HOST | Reuse host date input; explicit date data, not wall-clock reads. |
| desk | registry:ui | NOT_NEEDED | Do not copy the green-linen desk, lamp scene or global page skin into Prof Rod articles. |
| dialog | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host owns focus trapping, portals and dismissal. |
| direction | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host directionality contract; pure geometry receives direction explicitly. |
| doodle | registry:ui | KEEP_MECHANIC_REPLACE_ART | Keep structural marks as recipes; replace illustrative payloads with authorised Prof Rod-universe assets or omit. |
| drawer | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host owns touch/focus/navigation behavior. |
| dropdown-menu | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing Radix menu, shared visual state only. |
| dropzone | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host upload validation and permissions are retained. |
| empty | registry:ui | KEEP_UI_KIT_DEFER_HOST | Honest empty state with an existing cast asset, no invented success. |
| envelope | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional document-handoff container; no mail-send behavior in the visual library. |
| field | registry:ui | KEEP_UI_KIT_DEFER_HOST | Shared label/help/error grouping with accessible associations. |
| flip-card | registry:ui | KEEP_UI_KIT_DEFER_HOST | Controlled two-sided content; finite progress, no 3D CSS clock in pure core. |
| folder | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host tabs with optional paper geometry; no data/file ownership changes. |
| form | registry:ui | KEEP_UI_KIT_DEFER_HOST | Keep the consumer’s react-hook-form/validation; visual skin only. |
| handwritten | registry:ui | KEEP_EDITORIAL | Retain optional seeded short-label treatment, replace Kevin Sans and keep body text stable. |
| highlight | registry:ui | KEEP_EDITORIAL | Selectable semantic mark under real text; theme roles replace literal highlighter tones. |
| hover-card | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional host enhancement; required explanation remains in the document. |
| icon | registry:ui | KEEP_EDITORIAL | Useful non-cast utility glyphs for notes and controls, restyled through theme roles. |
| index-card | registry:ui | KEEP_EDITORIAL | Reusable short example or note with a heading, not a custom note per article. |
| input-group | registry:ui | KEEP_UI_KIT_DEFER_HOST | One accessible input frame with addons. |
| input-otp | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing authentication component; no new authentication flow. |
| input | registry:ui | KEEP_UI_KIT_DEFER_HOST | Native input behavior and host validation stay in place. |
| item | registry:ui | KEEP_UI_KIT_DEFER_HOST | Consistent list-row geometry for source and lesson lists. |
| kbd | registry:ui | KEEP_UI_KIT_DEFER_HOST | Readable keyboard shortcut label. |
| label-tag | registry:ui | KEEP_EDITORIAL | Name diagram inputs, outputs and evidence sources with one tag vocabulary. |
| label | registry:ui | KEEP_UI_KIT_DEFER_HOST | Preserve for/id and error semantics. |
| lettering | registry:ui | NOT_NEEDED | Do not port Kevin Sans/script/riso glyph treatments; use actual Fraunces/Routed Gothic text. |
| marker | registry:ui | KEEP_UI_KIT_DEFER_HOST | A controlled conversation separator, not a hidden lesson state. |
| marquee | registry:ui | NOT_NEEDED | Continuous moving prose works against reading and frame parity; omit. |
| mascot | registry:ui | KEEP_MECHANIC_REPLACE_ART | Replace all Stubby artwork with approved engine/BrandedImage cast artifacts; missing pose becomes an asset request. |
| menubar | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing keyboard semantics stay with Radix. |
| message-scroller | registry:ui | KEEP_UI_KIT_DEFER_HOST | Conversation host scrolling only; not a required article dependency. |
| message | registry:ui | KEEP_UI_KIT_DEFER_HOST | Reusable transcript container without a second conversation model. |
| napkin | registry:ui | NOT_NEEDED | Restaurant paper styling has no stated teaching use; omit from this programme. |
| native-select | registry:ui | KEEP_UI_KIT_DEFER_HOST | Native selection with a scoped shared skin. |
| navigation-menu | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing site navigation behavior. |
| notebook | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional exercise/navigation grouping, not a new note-taking application. |
| page | registry:ui | KEEP_EDITORIAL | Article-section and worksheet grouping, with existing content order preserved. |
| pagination | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing route and page-count semantics. |
| paper | registry:ui | KEEP_EDITORIAL | Base editorial material and padding geometry; no global desk or page reset. |
| peel-corner | registry:ui | KEEP_EDITORIAL | Optional paper-object affordance whose geometry must not hide words or source credits. |
| polaroid | registry:ui | KEEP_EDITORIAL | Frame an existing evidence image with source/alt/caption; not a replacement cast drawing. |
| popover | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing host positioning/focus semantics. |
| progress | registry:ui | KEEP_UI_KIT_DEFER_HOST | Progress value comes from the host or computed data, not an internal animation. |
| prompt-input | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional agent-demo host input; no provider or execution behavior. |
| quote | registry:ui | KEEP_EDITORIAL | Shared pull-quote and attribution with live text and honest source. |
| radio-group | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing exclusive-choice semantics. |
| rating | registry:ui | KEEP_UI_KIT_DEFER_HOST | A supplied or reader-entered value, never fabricated review evidence. |
| receipt | registry:ui | KEEP_EDITORIAL | Evidence summary layout; actual receipt data remains owned by the consumer. |
| resizable | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host-owned workspace panes; no DOM measurement in pure content. |
| reveal | registry:ui | KEEP_EDITORIAL | Explicit step/progress presentation; remove internal observers/timers from the pure component. |
| ribbon | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional bookmark/status shape with supplied meaning. |
| scribble | registry:ui | KEEP_EDITORIAL | A named annotation mark; never replace required readable content with scribble-bars. |
| scroll-area | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host scroll mechanics; avoid clipping document reading. |
| seal | registry:ui | KEEP_UI_KIT_DEFER_HOST | Rubber-seal geometry only for a truthful supplied label; no invented accreditation, approval or signature. |
| select | registry:ui | KEEP_UI_KIT_DEFER_HOST | Keep existing Radix select and accessible labels. |
| separator | registry:ui | KEEP_EDITORIAL | Consistent chalk section rule. |
| sheet | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing modal sheet behavior. |
| sidebar | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host layout/navigation only; not a new app shell. |
| signature-pad | registry:ui | NOT_NEEDED | Freehand signature capture is outside article/visual-system scope. |
| signature | registry:ui | NOT_NEEDED | Do not invent an author signature or imply endorsement from a decorative script. |
| skeleton | registry:ui | KEEP_UI_KIT_DEFER_HOST | Honest loading state; full article SSR content must not stay hidden. |
| sketchpad | registry:ui | NOT_NEEDED | Freehand drawing tool is outside the slice and must not become a route to invent cast art. |
| slider | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host-controlled parameter choice using the same computed visual inputs. |
| sonner | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing toast provider remains consumer-owned. |
| spinner | registry:ui | KEEP_UI_KIT_DEFER_HOST | Async host status skin only; no timer in pure visual components. |
| squiggle | registry:ui | KEEP_EDITORIAL | Short emphasis/continuation line from one seeded recipe. |
| stamp-button | registry:ui | KEEP_UI_KIT_DEFER_HOST | Button semantics plus shared stamp geometry; no fake approval. |
| stamp | registry:ui | KEEP_EDITORIAL | Source-backed label treatment; never fabricate approval, payment or certification. |
| stepper | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host navigation between complete teaching steps. |
| sticker-board | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional asset placement host; cannot mint cast artwork. |
| sticker-picker | registry:ui | KEEP_UI_KIT_DEFER_HOST | Choose only from a source-bound approved artifact catalogue. |
| sticker-sheet | registry:ui | KEEP_UI_KIT_DEFER_HOST | Reference catalogue of authorised cut-outs, not a new art family. |
| sticker | registry:ui | KEEP_MECHANIC_REPLACE_ART | Keep placement/cut-border/shadow mechanics; payload is an engine/BrandedImage-exported asset with exact source and permission. |
| sticky-note | registry:ui | KEEP_EDITORIAL | First-slice short caveat/worked note; real text, explicit material and contrast. |
| strike | registry:ui | KEEP_EDITORIAL | Show a corrected misconception while preserving original text and accessible meaning. |
| switch | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing boolean-control semantics. |
| table | registry:ui | KEEP_EDITORIAL | Accessible data table sourced from the same computed inputs as its figure. |
| tabs | registry:ui | KEEP_UI_KIT_DEFER_HOST | Accessible host state, same content/source model. |
| tally | registry:ui | KEEP_EDITORIAL | Computed counts with the same numeric source as the prose/data table. |
| tape | registry:ui | KEEP_EDITORIAL | Optional framing prop for existing evidence and notes, not a second illustration system. |
| tear-off | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional worksheet/download container; links and permissions stay host-owned. |
| textarea | registry:ui | KEEP_UI_KIT_DEFER_HOST | Native multiline input behavior. |
| ticket | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional activity-access display; eligibility comes from actual host data. |
| toggle-group | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing controlled multi/exclusive selection. |
| toggle | registry:ui | KEEP_UI_KIT_DEFER_HOST | Existing pressed semantics. |
| tooltip | registry:ui | KEEP_UI_KIT_DEFER_HOST | Optional host enhancement, never the sole label/explanation. |
| typewriter | registry:ui | KEEP_UI_KIT_DEFER_HOST | Host clock may choose a finite text reveal; final/no-JS states show all words. |
| typing-indicator | registry:ui | KEEP_UI_KIT_DEFER_HOST | Conversation host state only, outside the article slice. |
| typography | registry:ui | NOT_NEEDED | Do not port global Kevin Sans typography defaults; existing prose and actual Fraunces/Routed Gothic roles remain authoritative. |
| underline | registry:ui | KEEP_EDITORIAL | Single/double/wavy term emphasis, driven by supplied line boxes and progress. |
| announcement-bar | registry:block | NOT_NEEDED | Do not port this complete announcement-bar application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| calendar-planner | registry:block | NOT_NEEDED | Do not port this complete calendar-planner application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| chat-app | registry:block | NOT_NEEDED | Do not port this complete chat-app application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| checkout-01 | registry:block | NOT_NEEDED | Do not port this complete checkout-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| cta-01 | registry:block | NOT_NEEDED | Do not port this complete cta-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| dashboard-01 | registry:block | NOT_NEEDED | Do not port this complete dashboard-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| dashboard-analytics | registry:block | NOT_NEEDED | Do not port this complete dashboard-analytics application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| dashboard-finance | registry:block | NOT_NEEDED | Do not port this complete dashboard-finance application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| empty-inbox | registry:block | NOT_NEEDED | Do not port this complete empty-inbox application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| empty-search | registry:block | NOT_NEEDED | Do not port this complete empty-search application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| error-404 | registry:block | NOT_NEEDED | Do not port this complete error-404 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| error-500 | registry:block | NOT_NEEDED | Do not port this complete error-500 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| faq-01 | registry:block | KEEP_PATTERN_ONLY | Reusable question/details composition for an article appendix, not new FAQ copy. |
| features-01 | registry:block | NOT_NEEDED | Do not port this complete features-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| file-explorer | registry:block | NOT_NEEDED | Do not port this complete file-explorer application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| footer-01 | registry:block | NOT_NEEDED | Do not port this complete footer-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| forgot-password-01 | registry:block | NOT_NEEDED | Do not port this complete forgot-password-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| inbox | registry:block | NOT_NEEDED | Do not port this complete inbox application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| kanban-board | registry:block | NOT_NEEDED | Do not port this complete kanban-board application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| landing-hero-01 | registry:block | NOT_NEEDED | Do not port this complete landing-hero-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| landing-hero-02 | registry:block | NOT_NEEDED | Do not port this complete landing-hero-02 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| login-01 | registry:block | NOT_NEEDED | Do not port this complete login-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| login-02 | registry:block | NOT_NEEDED | Do not port this complete login-02 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| login-03 | registry:block | NOT_NEEDED | Do not port this complete login-03 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| login-04 | registry:block | NOT_NEEDED | Do not port this complete login-04 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| login-05 | registry:block | NOT_NEEDED | Do not port this complete login-05 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| logos-01 | registry:block | NOT_NEEDED | Do not port this complete logos-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| newsletter-01 | registry:block | KEEP_PATTERN_ONLY | Possible shared signup skin only; existing consent and subscription contracts remain unchanged. |
| notes-app | registry:block | KEEP_PATTERN_ONLY | Study its margin/mark toolbar composition; keep the article pattern, not the note-storage application. |
| onboarding-01 | registry:block | NOT_NEEDED | Do not port this complete onboarding-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| otp-01 | registry:block | NOT_NEEDED | Do not port this complete otp-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| pricing-01 | registry:block | NOT_NEEDED | Do not port this complete pricing-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| profile-page | registry:block | NOT_NEEDED | Do not port this complete profile-page application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| reset-password-01 | registry:block | NOT_NEEDED | Do not port this complete reset-password-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| settings-appearance | registry:block | NOT_NEEDED | Do not port this complete settings-appearance application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| settings-billing | registry:block | NOT_NEEDED | Do not port this complete settings-billing application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| settings-notifications | registry:block | NOT_NEEDED | Do not port this complete settings-notifications application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| settings-profile | registry:block | NOT_NEEDED | Do not port this complete settings-profile application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-01 | registry:block | NOT_NEEDED | Do not port this complete sidebar-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-02 | registry:block | NOT_NEEDED | Do not port this complete sidebar-02 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-03 | registry:block | NOT_NEEDED | Do not port this complete sidebar-03 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-04 | registry:block | NOT_NEEDED | Do not port this complete sidebar-04 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-05 | registry:block | NOT_NEEDED | Do not port this complete sidebar-05 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-06 | registry:block | NOT_NEEDED | Do not port this complete sidebar-06 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-07 | registry:block | NOT_NEEDED | Do not port this complete sidebar-07 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-08 | registry:block | NOT_NEEDED | Do not port this complete sidebar-08 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-09 | registry:block | NOT_NEEDED | Do not port this complete sidebar-09 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-10 | registry:block | NOT_NEEDED | Do not port this complete sidebar-10 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-11 | registry:block | NOT_NEEDED | Do not port this complete sidebar-11 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-12 | registry:block | NOT_NEEDED | Do not port this complete sidebar-12 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-13 | registry:block | NOT_NEEDED | Do not port this complete sidebar-13 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-14 | registry:block | KEEP_PATTERN_ONLY | Reference for an optional article table of contents; reuse existing site navigation, not the full shell. |
| sidebar-15 | registry:block | NOT_NEEDED | Do not port this complete sidebar-15 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-16 | registry:block | NOT_NEEDED | Do not port this complete sidebar-16 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| sidebar-shared | registry:block | KEEP_PATTERN_ONLY | Host-only reusable accessible navigation parts; keep only pieces actually used. |
| signup-01 | registry:block | NOT_NEEDED | Do not port this complete signup-01 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| signup-02 | registry:block | NOT_NEEDED | Do not port this complete signup-02 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| signup-03 | registry:block | NOT_NEEDED | Do not port this complete signup-03 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| signup-04 | registry:block | NOT_NEEDED | Do not port this complete signup-04 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| signup-05 | registry:block | NOT_NEEDED | Do not port this complete signup-05 application/marketing/authentication shell; existing products own those flows. Retain only already-listed shared component mechanics. |
| testimonials-01 | registry:block | KEEP_PATTERN_ONLY | Keep quote arrangement mechanics only with real supplied quotations; never fabricate testimonials. |
