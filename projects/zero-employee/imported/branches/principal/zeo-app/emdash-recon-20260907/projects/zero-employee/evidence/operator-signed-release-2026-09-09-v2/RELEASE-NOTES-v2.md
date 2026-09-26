Download the DMG below, drag ZEO.app into Applications, and open Zeo.

This is the small Operator app with optional on-device voice and notes. The installer is **4.15 MB**, Developer ID signed, Apple notarized and stapled. Apple Silicon; macOS 14 or later. Version 0.4.0, build 5.

In Settings, choose **Add local capabilities…**. Zeo shows the size and downloads only after you choose Download. Voice needs about 625 MB; notes about 652 MB. Their shared runtime is reused. Downloads support progress, cancellation, retry and verified offline reuse. You can also request voice with **Read answer aloud**, or notes after a saved meeting using **Create notes on this Mac**.

Components are hosted publicly at [zeo-assets](https://github.com/profrod-principal/zeo-assets/releases/tag/local-capabilities-v1). Zeo verifies exact size, SHA256 and the native runtime’s Developer ID. Conversations are not uploaded to the download host. The production installer and actual local voice/notes generation passed using only anonymously downloaded components.

For review without an enrolled runtime, choose Rod’s day or David’s print shop in Settings. These are labelled examples. Import an existing runtime connection in Settings for enrolled work. The new download screens and generated voice are ready for the Operator’s visual and listening review.

Source: `d30d8e4404a96cbc9420550a6e69f43705fa4fbf`. [PR108](https://github.com/rodriveracom/zero-employee/pull/108) applies the change to current main after PR107 merged; its entire app directory matches the release source. This build supersedes review.1 and adds the functioning optional-download path; the earlier release remains available as a historical artifact.
