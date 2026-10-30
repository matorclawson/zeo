# ZBS156 source review

sow: zeoreviewer-SOW-01

REQUEST_CHANGES for PR156 at ad52640b83114f106de0702409bc06790d3a566a, base399ebe62fc193719134939bd735b9dd953b204c0.

Two MEDIUM findings block approval. The new builder embeds the actual class payload in the engine, contrary to the repository's explicit operator content boundary. Split the content into zeobroadcastingstudio-assets and retain reusable generator logic here. Existing generators and a request to version this builder do not prove an exception.

The builder also writes directly to arbitrary OUT with open(..., "w"), bypassing destination.mjs. A caller can target the engine content links, a dirty or unpinned content clone, the studio .content checkout, or overwrite the input/existing hand edits. Stage privately and publish through the existing destination/overwrite guard before any content write. Update the invocation and verify meaningful refusal cases under the owner's normal execution path.

Exact source bytes and two-file scope were checked. The script hash matches the supplied historical-builder pin. Full exact-head gate is pending; no candidate execution, loaded-output regeneration or educational-quality review was performed. Detailed findings and unsigned verdict are in the adjacent source proof and verdict JSON files.
