# Zeo Operator with fast background recording

Source: `86e7feeccc7ed1ba6e1b66a5e401993542604139`. Version 0.4.0 build 6, Apple Silicon, macOS 14 or later.

Developer ID signed by Rodrigo Rivera, team 4CY8NU24K8. Apple accepted the app and disk image; both tickets are stapled. Gatekeeper accepted the disk image and its mounted app. No model weights, optional native engines, personal runtime connection, credentials, transcripts or cache are bundled.

Recording now has one-time setup, direct Record and Control-Option-R, an app-owned background session and the floating companion. Call audio uses a native Core Audio process tap on macOS 14.2 or later, with the existing ScreenCaptureKit fallback on 14.0 and 14.1. macOS audio permissions still apply. Empty speech channels finish immediately; saving has an eight-second speech deadline and runs in the background. Meetings opens as a local library. Synthetic speech, real cross-process audio buffers, background ownership and hosted native compositions were tested; an actual Zoom or Meet call and the visual experience await the Operator’s review.

The installer stays small. Settings > Add local capabilities offers voice and notes with download sizes, explicit consent, progress and cancellation. Voice can also be requested through Read answer aloud, and notes after a saved meeting. Components come anonymously from the public profrod-principal/zeo-assets release local-capabilities-v1; exact sizes, SHA256 digests and the runtime Developer ID are verified before use. Installed components are reused offline.

Install by dragging ZEO.app into Applications. Rod’s day and David’s print shop are labelled review examples and require no runtime credentials. Existing enrolled work can be connected in Settings. The download installer and actual on-device speech and grounded notes were tested using only public downloaded assets; the new visual surfaces and voice quality await the Operator’s review.
