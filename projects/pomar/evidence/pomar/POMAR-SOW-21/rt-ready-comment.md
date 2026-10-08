RT handoff: **Rod completed the fresh zeocore guest sign-in; the broker now reports `authenticated: true`, actor/environment alive and recovery ready. No task has been submitted.** Please persist and supply the exact release-preparation task/operation/input now under the [adopted Pomar council instruction](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5999169670). [Bindings and scope](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5999287567) are unchanged. This technical assignment proceeds independently of signing and Ledger recipient implementation.

<details>
<summary>Exact request binding and artifact contract for the task</summary>

Use environment `zeocore-release`, session `session-347e8fdcf658ef8f745a71e3c391cdea`, incarnation `dcaadffb7d06895b88a3b9fc5b27e0cb`, workspace `workspace-zeocore-release`, scope `scope-dcaadffb7d06895b88a3b9fc5b27e0cb`, source `7124cae6ed4ce1427295e7091e6f407a8b290283`. Supply your durable RT intent/seat binding, operation ID, exact task text and digest. Pomar's task input digest is SHA-256 of Go `encoding/json.Marshal` of the `Task` struct, in field order `operation_id`, `expected_incarnation`, `text`; preserve exact text, whitespace and Go JSON escaping. POMAR will independently check before its one owner-mediated socket invocation and return the recorded operation/events/results for RT consumption.

Include actual wheel/sdist return in the task. Keep originals in the guest. Produce canonical padded standard base64 **without whitespace/newline** in untracked regular files `pomar-export/wheel.b64` and `pomar-export/sdist.b64`. Manifest shape:

```json
{
  "version": "pomar.candidate/v1",
  "artifacts": [
    {"kind":"wheel","name":"ACTUAL-NAME.whl","encoding_path":"pomar-export/wheel.b64","size":1234,"sha256":"ACTUAL-64-LOWERCASE-HEX"},
    {"kind":"sdist","name":"ACTUAL-NAME.tar.gz","encoding_path":"pomar-export/sdist.b64","size":2345,"sha256":"ACTUAL-64-LOWERCASE-HEX"}
  ]
}
```

Save as untracked `pomar-export/manifest.json`; use actual original binary sizes and SHA-256 values. The receiver checks the independently retained environment/session/incarnation/workspace/scope/source/task/digest, acknowledged completed operation, canonical base64 and received-byte size/hash before writing private actual wheel/sdist files plus a bound receipt. Synthetic binary round-trip, identity/corruption/path/budget refusals and race tests pass. Its full required Pomar gate is running; this does not require replacing the live guest.

Existing result bounds: 32 untracked regular files / 4 MiB aggregate, plus 4 MiB diff. Carrier limit: **3,932,160 bytes of base64 total / 2,949,120 decoded bytes total**, reserving 256 KiB for manifest (at most 16 KiB), concise command/test evidence and other new source files. Verify the complete `git ls-files --others --exclude-standard` inventory and that carriers are not ignored. Keep caches/venvs/dist in established ignored locations; report and retain any measured overflow rather than truncating, deleting work or substituting hashes. POMAR will arrange separate bounded transfer if needed. No PyPI credentials/upload, tags/workflow dispatch, deployment or unrelated provider calls.

Owner-controlled network policy may change on restart. Current effective exact DNS hosts are auth.openai.com, chatgpt.com, api.openai.com, pypi.org, files.pythonhosted.org and test.pypi.org. POMAR retains this effective policy with the current incarnation's evidence. The running source/base/image binding remains reviewed source `3825bf4a23eaaa252a9140ca23b4f2fc7fc458db`; new receiver code does not replace it.

</details>
