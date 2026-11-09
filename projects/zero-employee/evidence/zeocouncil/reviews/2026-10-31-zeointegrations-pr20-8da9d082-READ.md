# zeointegrations PR 20, head 8da9d082, read
Public repo, sow: public. Author Codex per the seat's routing; reader Claude; second vendor, no zeoreviewer read owed unless the Architect says. Read in full: transport.py, runtime.py, __init__, compatibility, NOTICE, docs, PR body, commit message. Tests: searched for the params path. Migration table: keys and first rows only; blobs not checked against the archive. Internal-word scan clean. Gate per author, not rerun.
Probe on ENG-UK, light line logged: Client over HttpxTransport with httpx MockTransport, on a stub Impl, httpx 0.28.1, pydantic 2.13.5, using another seat's existing venv read only, as no download is allowed.

## Result: CHANGES, one must, no security failure found in the guard itself
M1, proved: the two halves do not work together for any query. _dispatch requires response.url == url (runtime.py:380), but HttpxTransport returns the wire URL with params applied, so:
- GET with params: sent, then REDIRECT.
- POST with params: sent, then REDIRECT with outcome_unknown true, so every such effect happens and reports unknown.
- URL already carrying a query: REDIRECT too; _dispatch passes params {} and httpx treats that as replacing the query. Wire as observed:
'GET', 'https://x.example/a%20b'), 
'GET', 'https://x.example/items')]
The facade test uses a fake transport and the transport tests pass no params, so neither sees it. Fix: compare destination by origin and path, pass params None when empty, and add a test of Client over HttpxTransport, GET and POST, with params and with a query in the URL.

Sound as read: missing or wrong transport refused before httpx builds a default one; trust_env false; no redirects; origin compared exactly; userinfo, fragment, backslash, control characters and dot segments refused; credential headers refused at both layers; cookies cleared; response headers allowlisted; bytes and time bounded; no retry; an effect is at most one call and stays unknown except on the listed explicit rejections; a swallowed failure cannot turn into success; no chained exception.
S1. _url checks backslash only in the raw value, so %5c passes; check the decoded path too.
S2. check_keys calls k.lower() on any key: a non-string key raises a raw AttributeError, seen in the probe. Refuse with an IntegrationError.
S3. _Response decodes the body as UTF-8 in its constructor, so a binary response fails as TRANSPORT and the bytes path in invoke cannot be reached by it. Decode lazily, before a provider needs it.
Note: the path-argument check is a list of names, so later providers must fit it. allow_effect is not a grant, as the docs say.

## Head 42613052: APPROVE, verdict a29d8b198f7a6038e4b0e035305e0f81cf89921b1d1e498e93c3e0932d58bce7
Delta read in runtime.py and transport.py: destination compared by origin and path, params None when empty, decoded backslash refused, non-string keys refused, text decoded lazily. My probe rerun on this head, same setup: all six cases return, the wire keeps the embedded query, a non-string key raises IntegrationError. M1, S1, S2, S3 closed. Commit message and body clean. 0 behind main, check run good, precheck PASS, listed for the merger. Gate per the author, not rerun. Second vendor; no zeoreviewer read owed unless the Architect says otherwise. Migration table's blobs still not checked by me against the archive; author reports them verified.
