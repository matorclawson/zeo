<!-- MOVED-FROM: sovereignagents-platform/docs/phase-wp/915-seed-selection.md
     last-code-commit: 494792b26a4bf89623c2063aaa1e104b44869fcf
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-06-13 · **Last-updated:** 2026-06-13 · **Status:** MOVED-FROM-CODE  (§13)

# 915 Seed Selection Report (phase-wp-00b)

Seed model: background.seed = hash32(`915|<momentId>`) — transcription proven
against all eight 913 IR seeds AND cross-checked against live bgSeed at build.
floorLine("9x16") = 28%. Search: 676 nonce candidates per beat.

| Beat id | Seed | Score | Stress selected |
|---|---|---|---|
| scene-outdoor-promote-left-lh-01 | 1389413135 | 197.2 | BoomerangBanner (demoted would-promote, blur 2, op 0.47) at canvas (217,1124) inside speaker rect HEAD zone |
| scene-lab-promote-right-sm-02 | 3462195057 | 214.5 | WallPanel (demoted would-promote, blur 2, op 0.64) at canvas (891,962) inside speaker rect HEAD zone |
| scene-office-cluster-center-rg-03 | 2224304288 | 27.9 | 2 orbitals in head zone: KidneyShape@(207,1072)op0.20, StarburstOrnament@(471,1105)op0.20 |
| scene-serverroom-cluster-left-hn-04 | 3896907066 | 35.8 | 3 orbitals in head zone: StarburstOrnament@(505,1034)op0.20, StarburstOrnament@(625,1019)op0.07, StarburstOrnament@(10,980)op0.20 |
| scene-marketplace-edge-right-xf-05 | 3358664728 | 86.1 | 5 straddlers: RetroKiosk 17vb from crop edge; StreetLamp 10vb from crop edge; BoomerangBanner 7vb from crop edge |
| scene-factory-promote-center-pb-06 | 799419187 | 215.0 | WorkflowCapsule (demoted would-promote, blur 2, op 0.65) at canvas (441,1158) inside speaker rect HEAD zone |
| scene-garden-cluster-left-fj-07 | 4047944571 | 30.1 | 2 orbitals in head zone: BoomerangShape@(85,1068)op0.18, BoomerangShape@(199,1063)op0.21 |
| scene-void-cluster-right-gw-08 | 2316081400 | 45.1 | 3 orbitals in head zone: StarburstOrnament@(683,1107)op0.20, StarburstOrnament@(539,1112)op0.21, StarburstOrnament@(743,1085)op0.21 |
| scene-lattice-overlay-center-jc-09 | 529559021 | 51.2 | 5 orbitals in head zone: KidneyShape@(142,976)op0.20, OrbitalDecoration@(600,1044)op0.21, CredentialNode@(296,1011)op0.11, … |
| scene-starfield-overlay-left-yl-10 | 1687525435 | 36.8 | 3 orbitals in head zone: StarburstOrnament@(90,1129)op0.13, KidneyShape@(543,1064)op0.22, KidneyShape@(26,1153)op0.17 |
| scene-driftfield-edge-hold-fs-11 | 2547905782 | 99.0 | 6 straddlers: CredentialNode 6vb from crop edge; KidneyShape 3vb from crop edge; KidneyShape 0vb from crop edge |

Promoted-class detector: blur === 2 && opacity >= 0.40 (the signature WP-00
demotes; orbitals max op 0.22, anchored/suspended non-promoted blurs are
0/1.5/3 — blur-2-at-high-opacity is unique to the promotion path).
Orbital-class detector: opacity <= 0.23. Edge detector: vb-x within 25 units
of the 9x16 slice-crop window.
