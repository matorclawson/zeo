PR92's external reviewers accepted pending cancellation and requested one evidence correction: the fault tests inject errors after storage operations; they do not interrupt the process or force storage syscalls to fail. The guide now states that precisely.

During full verification, the existing launchd unsafe-directory test failed under umask 077 because mkdir 0755 produced a safe 0700 fixture. The test now explicitly chmods and checks 0755 before checking refusal. Runtime behavior is unchanged.

Validation: launchd race tests under umask 077 and 022; full make verify. The original failure, diagnosis, reviews and complete source evidence are preserved in the downloadable acceptance packet on org issue 602.
