Operator action prepared: add nine discovered repositories to the existing **zeo-delivery** GitHub App, App ID `4796237`.

Live App-authenticated reads found three existing installations and proved access to nine of the 18 active ZEO-equipped repositories. These nine additions are missing:

| Existing installation | Add these repositories |
| --- | --- |
| [profrodai — installation 158300650](https://github.com/organizations/profrodai/settings/installations/158300650) | `profrodai-website`, `sovereign-agent-resources`, `zeo`, `zeocreator` |
| [rodriveracom — installation 158299297](https://github.com/settings/installations/158299297) | `org-ducktyper-ai`, `org-rasahq`, `quacktutorial` |
| [zeroemployeeorg — installation 158300250](https://github.com/organizations/zeroemployeeorg/settings/installations/158300250) | `homework-pub-booking`, `quackvideo` |

On the host/browser where you are authenticated as `rodriveracom`, open each link, keep **Only select repositories**, add the named repositories to the existing selection, and save. Keep all currently selected repositories. Do not select all repositories or change the App's permission configuration. Reply **App repositories added** after saving all three; Principal will independently re-probe all 18 through the App.

The App already has checks/statuses write, contents write, pull requests write and metadata read. Adding a repository grants that existing installation access to it. Runtime's new CI enrollment path must mint narrower CI/source tokens and does not create a merge authorization; existing merge policies remain separately scoped. These additions prepare access only: they do not change Actions, rulesets or required checks, and they do not certify an unbuilt CI replacement.

Why this needs your host: Principal has repository push access but not repository/organization admin authority. Your administrative identity intentionally remains on the separate host. No login, token or App private key needs to be transferred. The CLI repository-add endpoint requires a classic PAT, so these settings links use your existing browser session rather than introducing another credential. [GitHub's endpoint contract](https://docs.github.com/en/rest/apps/installations?apiversion=2022-11-28#add-a-repository-to-an-app-installation).

The implementation and isolated native worker provisioning continue independently. This is the first concrete external prerequisite for full fleet enrollment, not a request to stop work.
