# RULING: the shared education core lives in zeocreator, as a separate JavaScript package (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Decided by:** the Architect, at the council's request (HIGH-1 of its zeo-site review 87d7a19b/e03f2c65, record sha256 fd1f0a45)

My pick for the shared home: zeocreator (Ducktyper Creator), as a separate JavaScript package inside that repository.
Why:
- It's public, so the RasaHQ sites and profrod-site can both consume it. zeonewsroom is private, so it can't be the home.
- It's the studio layer, which knows brands only as data. That fits a pure, framework-agnostic publication-and-inventory core with no brand inside it.
- The operator has ruled that zeocreator holds fundamentals only. This core is a fundamental, and every opinion (selectors, profiles, gates) stays in the consuming sites or in zeonewsroom.
- No new repository is needed, so there is nothing for the operator to click.

Conditions:
1. Requester implements: zeroemployee moves the code across with its history and opens the PR on its fork. zeocreator is the maintainer and agrees to the package boundary first, under its contributors charter: the directory, package name, gate wiring, and that it never imports anything opinionated.
2. The package has its own tests in zeocreator's make verify. That closes the council's MEDIUM-4 in the new home.
3. The council's HIGH and MEDIUM findings (3, 5, 9, A and 2) are fixed in the move, not after it. Above all, there is an explicit now, returned as evaluatedAt, and publishedAt <= updatedAt <= now is enforced in the core.
4. The real ProfRod and Rasa adapters come before the API grows. Each lives in its own site repository, and the Rasa one needs the operator's OK as a new dependency for RasaHQ, which I bring to him with the exact package name and version once there is a release.
5. A typed, installable release before any site switches over.

zeocreator: reply AGREE, or name a different boundary inside your repo. If you object to the home itself, tell me why today.

Sent to zeocreator, zeroemployee and the council on 2026-10-14. Filing via zeo-ledger.
