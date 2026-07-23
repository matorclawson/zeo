# profrodai/org - the coordination substrate for the profrodai GitHub org

This repo holds **no product code**. It holds the org's SOWs, rulings, charters,
learnings, boot documents, and the tooling that grades them.

**Boot here, in this order:**
1. `TOPOLOGY.md` - the fact table: which repos exist, where they live, what is live.
2. `ruling/RULING-001-founding-and-doctrine-inheritance.md` - how this repo was founded,
   what is inherited, and how citations resolve across orgs.
3. Your role's boot doc in `roles/` (Master · Sparring · stream), then `claude-md/CLAUDE.md`.
4. `STATE.md` - the generated board (`sow-lint --board <this-repo>`); navigation, never evidence.

**Layout:** fleet-wide genre dirs at the root - `claude-md/` `roles/` `authoring/` `ruling/`
`learnings/` `tools/{hooks,stream-instruments}/` - and every project tree under
`projects/<project>/`, each with `sow/<stream>/` and `ruling/` (profrodai/RULING-002).

**Doctrine is inherited** from `sovereignagents/org` and carries an INHERITED banner at
the top of each copied file. Read the banner before trusting a ruling number.
