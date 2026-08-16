---
intake: 2026-08-07-schema-and-classA-migration
project: zero-employee
genre: intake
created: 2026-08-07
status: PROMOTED
resolved_by: "ruling: RULING-212"
---
WHAT: finish the corpus migration. Two halves, deliberately separate: (a) lift ~270 files
carrying a stale schema_rev to 17, (b) write frontmatter into the ~357 Class-A files that
have none.
WHY: MEASURED today - ducktyper alone has 328 of 634 files with no frontmatter, DARK sits at
54 rows, and only 29 files corpus-wide are on schema_rev 17. The chartered RUN of 106 was a
scoping decision the corpus has outgrown; the denominator was never re-measured.
DONE WHEN: `zeo --triage` DARK reads 0, and `grep -c 'schema_rev: 17'` accounts for every
file that carries frontmatter at all.
NOT THIS: (a) and (b) are NOT one slice. The schema bump is MECHANICAL - a field-level
transform on files that already parse, and it belongs in the TOOL, not in a seat's judgment.
The Class-A write SYNTHESISES status and lifecycle from prose (RULING-203 s1) and stays
ADVISORY pending a verifier (RULING-201 s3). And neither starts before RULING-210 is BUILT:
writing 357 files while a migrated file still reports as `no frontmatter` means finishing the
program and seeing nothing change.
