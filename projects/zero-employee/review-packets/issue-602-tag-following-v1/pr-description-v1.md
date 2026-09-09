An assigned-branch push could also publish reachable annotated tags when Git configuration enabled `push.followTags`. Force `--no-follow-tags` in the internally constructed command so only the assigned branch is selected.

The disposable bare-repository regression enables tag following, creates an annotated tag, retains the same-name lightweight tag and foreign upstream, and checks the complete remote ref set plus branch commit IDs. It fails on the previous implementation and passes with this correction. Full `make verify` passed.

Addresses the remaining external finding on issue 602 after merged PR87. Full provider restoration and production cutover remain held. A complete single-file review packet with current source, patch and actual test evidence will be linked in the conversation.
