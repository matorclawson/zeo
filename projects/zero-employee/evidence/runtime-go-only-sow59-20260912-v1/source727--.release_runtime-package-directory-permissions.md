kind: patch

Create macOS runtime installer payload directories with explicit 0755 permissions while keeping the package working directory private. The v2 package script retains source, signature and notarization checks and refuses an existing output.
