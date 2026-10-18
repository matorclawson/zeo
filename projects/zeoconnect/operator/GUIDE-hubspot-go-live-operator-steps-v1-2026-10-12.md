
The ask: pass this to the operator. It's his part, three short steps. Times are UTC, counted from when #85 and #86 are both merged (call that M).

Before him (me, M to M+45 min): I deploy the release with both PRs and start the Broker on the tailnet only. Its allowlists at that point are no devices, and operations hubspot.newsletter.create_draft only. Admission is turned ON for the intake alone.

STEP 1, at M+45, about 2 minutes: type the HubSpot key into the Broker.
  ssh -t root@167.233.92.24 zeoconnect-hubspot-intake
- It asks for 'HubSpot Service Key (it is not shown)'. Paste the key and press Enter. Nothing echoes.
- It answers either 'Connected HubSpot portal <id> ...' or a plain refusal with 'nothing was stored'.
- The key must be from Rasa's portal (6711345), with the scopes marketing-email, content and communication_preferences.read, plus crm.lists.read for the report. I turn admission back OFF straight after.
- Within 10 minutes I send you the account report: portal, scopes, subscription types, office location, lists, templates and senders, and what only HubSpot's UI shows (the Marketing Hub tier and the sending domains).

STEP 2, at about M+60, about 1 minute: approve zeonewsroom's device.
- zeonewsroom starts pairing and gives the operator a short code.
- He opens https://connect.zeo.ac/device, signs in, enters the code and approves it.
- I then add that one device id to the Broker's allowlist and restart it, about 2 minutes. Any other device is refused and logged.

STEP 3, when zeonewsroom asks: approve the draft.
- The Broker returns an approval link on connect.zeo.ac. He opens it and checks the exact preview: subject, list, subscription type and the content digest. Then he approves.
- The draft appears in HubSpot. If the tier can't publish by API, he clicks Send in HubSpot to the operator-test list. That's the end of the automated part today.

Nothing else needs him. If any step refuses, I'll tell you within 5 minutes.
