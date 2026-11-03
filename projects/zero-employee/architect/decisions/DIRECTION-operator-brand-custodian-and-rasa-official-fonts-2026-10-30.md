# Operator direction: a brand custodian for every property; Rasa pictures with the official fonts

**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

Recorded 2026-10-30T12:06Z by the Architect. The operator, about 12:04Z, verbatim:

> "the newsletter has not got out yet, it was rejected by the design team as the images do not follow the rasa style, why aren't we using the official fonts? they are all in ~/Downloads in mator min STK BUREAU BOOK WEIGHTS.zip and STK BUREAU OTHER WEIGHTS.zip, we own the license and this again should be stored. This is a similar problem as we had with profrod where the images were similar to the brand, but were a much lousy version of the brand, one of our projects need to be the brand custodian, i don't know if it should be dt-proofreader or somewhere we have to make sure that not only the content for a given site is high quality and follows the style and matches the personas, but also that is on-brand editorially and visually"

## Corrections to earlier records
The Rasa newsletter did NOT go out. The Architect's note that it was scheduled and 'done' stands corrected: the design team rejected its images.

## Facts
- Why fallback fonts were used: rasa-community's generator (og-art.mjs at 6fac14d3) loads public/brand/fonts/fallback (Newsreader, Inter, JetBrains Mono). rasahq/brand names STK Bureau Serif, Sans and Sans Mono as primary and says the binaries are provisioned separately; nobody provisioned them, and no reviewer, including the Architect, checked which fonts the pictures used.
- Stored 30 Oct, originals unchanged: /Volumes/AIPEMedia1/media/rasahq/fonts/STK-Bureau/ (mode 700, files 600) with the EULA and SHA256SUMS.txt; files unpacked unchanged, no format conversion, in extracted/ beside them (58 files; Serif, Sans, Sans Mono). RasaHQ/brand and rasa-community are PUBLIC repositories: the binaries never go there, into mail, PRs, or any other property's work.
- EULA (Smuss Type Kiosk, updated April 2026) points that bind us: 4.1 no AI or machine learning use, analysis or processing of the Typeface(s), no conversion to other font formats except as needed for web implementation, no public repositories or servers open to unauthorised parties, no sharing with third parties except service providers working exclusively on the licensee's projects (3.3). 3.2 covers websites, social and online use. 2.7 an installable application needs an add-on. The licensee name and tier are not in the file.

## Design under the licence (pending the operator's answer)
Only a deterministic render tool opens the font files, from that private path, turning text into outlines in finished pictures. No seat reads, inspects, converts, embeds or uploads the binaries. A Rasa render's receipt names the font files and hashes; a Rasa render with fallback fonts refuses.

## Brand custodian (Architect's recommendation, in force unless the operator changes it)
dt-proofreader becomes the brand custodian for every property, independent of the writers and makers: one profile per property (rasahq first, then profrod, ducktyper) holding the checklists and pointing at, never copying, each source of truth: the style guide, rasahq/brand or the DuckTyper engine's brand for visuals, zeonewsroom's personas and rankings, and approved reference work. Nothing visual or editorial reaches the operator or an outside team without its pass against the profile, compared side by side with approved reference work. Calibration comes from real rejections (Rasa design team, operator). It can refuse; it does not create content.

## Addendum 1, 12:14Z
Operator, about 12:13Z, verbatim: "operator here, after the design team rejected the newsletter visually it was scheduled to go out on monday, and thus, this means we will need to refresh the external news articles and that give us time to add new tweets etcc". Send: Monday 2 Nov, time asked. Dates set: images 14:00Z and custodian 15:00Z today; news and tweets Sun 12:00Z; full text Sun 14:00Z; HubSpot steps Sun 18:00Z.
