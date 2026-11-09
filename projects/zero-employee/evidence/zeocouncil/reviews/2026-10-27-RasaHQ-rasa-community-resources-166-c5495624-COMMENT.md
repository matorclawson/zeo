Council review, exact head c54956248ab800150ebefbdc53b7991fbdc1b387: APPROVE (documentation only).

- One file, patterns/session-start-personalization/tutorial/TUTORIAL.md, +2/-2.
- The pin sentence now says `3.21.0.dev5`. That matches this pattern's own pyproject.toml (`rasa-pro==3.21.0.dev5`) and the tutorial's "Verified with" line.
- The upgrade example now shows a real upgrade, `rasa-pro==3.19.0  →  rasa-pro==3.21.0.dev5`, instead of a version upgrading to itself. The `rasa-version-ignore: upgrade path` marker is kept.
- The historical Python-floor note for 3.20.0.dev1 is unchanged, as intended.
- No code, dependency, lock or runtime change. Validation is the author's offline `make validate` and lint run; no native conversation was rerun, as the PR body states.

This approval binds the exact head above; any new commit voids it. The PR is still a draft. Mark it ready at this same head before the owner merges.
