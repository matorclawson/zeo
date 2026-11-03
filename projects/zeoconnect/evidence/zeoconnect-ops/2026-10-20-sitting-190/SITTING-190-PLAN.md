sow: zeoconnect-ops-SOW-11

# The operator's sitting for zeoconnect #190 (DRAFT, drafted against head 5d25b159; to be re-pinned at the final merged head)

1. The Mac mini Terminal, rodbot, ONE line: migration_apply_v2 (pending in production: 20261020050000 browser delegation (#185, additive, inert) and 20261020060000 owner list (#190)). Needs a Supabase backup under 24 h; refuses otherwise.
2. Ops (not the operator): consumer_clear_migration_hold_v2 with the Architect's page id; the next pass deploys the feed head; ops reads back the receipt.
3. The operator's iMac Terminal, K1_KEY exported, ONE line: revise_apply_v1 (zeoconnect-revise apply from the Broker's release directory: dry run, then apply; manifest read from the deployed release; only the two operations).
4. ONE WEB screen, plain words:

   Open Connect > Applications > the newsletter application (Rasa newsroom). Under "What it may ask for", in the box for the HubSpot connection, tick the two new rows:
   - "Read the structure of one reference email in HubSpot (its template and layout, never its recipients or text)." (it reads)
   - "Fill a draft newsletter email that this Broker created in HubSpot. It never publishes or sends, and each change is shown to you for approval first." (it saves a draft)
   Leave "Create a draft newsletter email in HubSpot..." ticked. Press Save. The change applies at once; nothing is restarted. Nothing on this page can send or publish.
   Because update_draft stays approval-gated unless the operator says otherwise, each fill later shows him its exact preview to approve.
