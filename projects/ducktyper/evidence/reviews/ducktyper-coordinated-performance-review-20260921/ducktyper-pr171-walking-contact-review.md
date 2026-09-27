# PR #171 — walking contact through the production episode path

Exact head: `5aadfd74b027b3be2346fd40464b5361b5204922`; base `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`.

[PR #171](https://github.com/rodriveracom/ducktyper/pull/171) adds a separate reproducible study with explicit stance windows during root travel. It reuses the accepted first-frame drift contract, compiler/materializer and production rig resolver. No new solver or tolerance is introduced. The accepted 993 study remains unchanged.

## What changed and why

The original study only declared planted feet after arrival. The new 992 study moves the root 160 delivery pixels over 45 frames, with foot-local counter-motion holding a declared world-space stance while the other foot swings. Contacts alternate at frames 15/30/45; the final foot lands at 55 and holds before the next moment. Every displayed travel frame has at least one declared support. Swing intervals are not silently judged as stance.

Five new travel contracts use the existing 0.5 px maximum drift, support first-frame. The remaining thirteen plant/turn/gaze/speech-gesture/carry contracts are preserved. Removing authored foot counter-motion (without changing root travel) fails the three moving stance windows. This negative control uses the real resolver after an authored IR mutation, not merely an injected reported number.

The standard midpoint command initially refused articulated content because it had no opt-in forwarding. The patch adds `--experimental-articulated`, default false, to the CLI and still renderer. Experimental stills have distinct props/output names and remain UNKNOWN qualification. Hold/reveal selection is unchanged. The original refusal log is retained; four subsequent opted-in stills rendered successfully.

## Validation and exact identities

- Four focused compile/materialize/resolver/contact tests and two CLI forwarding tests passed.
- Full `dt verify`, content lint, density gate, doctor and normal pre-push gate passed.
- **Clean-head production run `20260921045718`**, 1080x1080, 30 fps, 360 frames: all 18 contracts pass.
- The clean render's decoded frames match all 360 frames of initial dirty candidate run `20260921044433`.
- Separate midpoint run `20260921044830`: all four stills passed. These are separate renders, not movie-frame evidence.
- Real Studio evidence journey passed: reload/Back, source navigation, frame and tab changes, compact layout, no extra packet requests during changes, no page exceptions.
- Hosted CI is pending at filing; independent review remains required.

The render's code identity is clean; the generated authoritative moments file and supplied PCM recording remain vault/local artifacts and are separately digest-bound. This does not imply the recording is committed or that an arbitrary checkout contains it.

## Render code identity

```json
{
  "code": {
    "revision": "5aadfd74b027b3be2346fd40464b5361b5204922",
    "dirty": false,
    "excludedGeneratedPaths": [
      ".episode-cache/",
      ".content-collections/generated/",
      "packages/assets/public/episodes/"
    ],
    "worktreeDigest": "sha256:9f59bff7d7e9e0b74c503d76b7dd161f1a8fa6793cbfc2324a7fb86fdb8940ea"
  },
  "sourceHash": "sha256:0cb06cd31130a7faa01336cd90f80f9df65c6335f40dea9faf2a00ed708f8e54",
  "materializedIRDigest": "sha256:899fc948cd01969d2af90bc26d716d8a65a10ce65d6f7e275b4c2e1291a4a145",
  "dependencies": {
    "fingerprint": "sha256:eb52493a4fa5e6ed177ebb4c2f1d8e39fbc0069c5f1ffc21d746a61fdf22b783",
    "entries": [
      [
        "compiled/992-fixture-walking-contact/voice/gesture-03.wav",
        "sha256:cf5be70476a90cb91c73c4981fc2a9f3132bdfdabdc5b9159b44d956bbb6d91e"
      ],
      [
        "compiled/fixture-walking-contact/bed.wav",
        "sha256:40fee44621cb8d6c46608f1dbe9a8a98a51aec169d344282658d66d50684e158"
      ],
      [
        "fonts/BitcountSingle-VariableFont_CRSV,ELSH,ELXP,slnt,wght.ttf",
        "sha256:c4d16dfd9bbfbae68cd523a0a34cae8fd01f3324f305affec8908508111614b0"
      ],
      [
        "fonts/Fraunces-Italic-VariableFont_SOFT,WONK,opsz,wght.ttf",
        "sha256:d638f010ca6d6c3f223524a65ad426242cf8e30b24e491e033138b5d2f74c8a9"
      ],
      [
        "fonts/Fraunces-VariableFont_SOFT,WONK,opsz,wght.ttf",
        "sha256:99b365ece2cccd7d7baf879cc141f1fa9f2d20690fe025bc3003b01dff098f05"
      ],
      [
        "fonts/Inter_18pt-Black.ttf",
        "sha256:f04a43cde09da7a0ec01526347dac368980098410321ab8edc9e5c61b9d1c45f"
      ],
      [
        "fonts/Inter_18pt-BlackItalic.ttf",
        "sha256:38f0614f651074578af431531c2f081c7a9386fc74d68c695f305ba47904220f"
      ],
      [
        "fonts/Inter_18pt-Bold.ttf",
        "sha256:30a5c45ec23a594af2effe8d3b589ad22c2dede27441050a1604d00ff82fd0dc"
      ],
      [
        "fonts/Inter_18pt-BoldItalic.ttf",
        "sha256:faef7d798934e94c9d6b0871c54900b270e3d1930c0b096ab690d974dfef806c"
      ],
      [
        "fonts/Inter_18pt-ExtraBold.ttf",
        "sha256:99fa7026168b7cd8077c99a365eeb0a57d736296afc866d033039817aa787fbd"
      ],
      [
        "fonts/Inter_18pt-ExtraBoldItalic.ttf",
        "sha256:b8e2b85755c8877bc6e4e540b22b24cc8b9892d69d122c674e4eab584f957f6a"
      ],
      [
        "fonts/Inter_18pt-ExtraLight.ttf",
        "sha256:8410d5b8b691adc1df06fc946c11efc85963a7e4ac6a35acbb1e392a997cc730"
      ],
      [
        "fonts/Inter_18pt-ExtraLightItalic.ttf",
        "sha256:3cd9e347924944acaf5aa8958b59c0ef22420ac973c94ef44d10b0d58fae3d55"
      ],
      [
        "fonts/Inter_18pt-Italic.ttf",
        "sha256:1fe26d47c840ef8767635967acaa50ee43a57794fa00a03bf042ee4aab2792c4"
      ],
      [
        "fonts/Inter_18pt-Light.ttf",
        "sha256:f0e82b52327efcb68e1b181019ad81d6773bc5ee2addb0b3588d5712740054cd"
      ],
      [
        "fonts/Inter_18pt-LightItalic.ttf",
        "sha256:8fd3f38ea3d248fb65d99db13a88abd8feb2deca519ef454e5ef8db3e79e29e4"
      ],
      [
        "fonts/Inter_18pt-Medium.ttf",
        "sha256:7c7206c451a89a8fa8f38f3c217f67e60b830db9e21645e36155cc62cd1f9903"
      ],
      [
        "fonts/Inter_18pt-MediumItalic.ttf",
        "sha256:9b9858739c528923132c6cfdba8eb4836d44b4fae2bec190fac3736ba0957465"
      ],
      [
        "fonts/Inter_18pt-Regular.ttf",
        "sha256:3e5f90a0138b38de4cf4d779ad78391974ea1df776b9164842bdcbb60ce383c5"
      ],
      [
        "fonts/Inter_18pt-SemiBold.ttf",
        "sha256:a8b276e25bb13dfa39cface35cc92aff9a7d5f1b96143f0df8c66351ccfed2a4"
      ],
      [
        "fonts/Inter_18pt-SemiBoldItalic.ttf",
        "sha256:634c101488742afc966033519a7159566624c64e7a27870f9631422b542cba92"
      ],
      [
        "fonts/Inter_18pt-Thin.ttf",
        "sha256:49af22a61adc89b3cba20525fd0a99d8bb39d111e6ccc73b1ab612810b754828"
      ],
      [
        "fonts/Inter_18pt-ThinItalic.ttf",
        "sha256:07a97acc1e71a3bf9da9440d5137d2f765d54fcf14f35f9fa26bcd9fe37b3a9f"
      ],
      [
        "fonts/Inter_24pt-Black.ttf",
        "sha256:532bb29b05672483bd431caf23173dcdff15fb15460597aa344b6467d9b01721"
      ],
      [
        "fonts/Inter_24pt-BlackItalic.ttf",
        "sha256:ea7c520b50dc554885abc5a7ecebc05d03dc8ae2abcbbad0822929cfcc74c3c9"
      ],
      [
        "fonts/Inter_24pt-Bold.ttf",
        "sha256:9a2a0b55e203727936212904dedea502e678ba0d6c27851cab1f5eec3d23ef98"
      ],
      [
        "fonts/Inter_24pt-BoldItalic.ttf",
        "sha256:69a404875f7b5b512ec4b28ae84d96d34c2d223060463a906c1334f8460d6482"
      ],
      [
        "fonts/Inter_24pt-ExtraBold.ttf",
        "sha256:a39a597b8e9f869916603b935173e0b444298e012b08a5ed6ab9bbc4f4572212"
      ],
      [
        "fonts/Inter_24pt-ExtraBoldItalic.ttf",
        "sha256:aeb6b8df30067fcd65af73504e3b24ef7c8871bdaa3d8eec15d8460ff7e16365"
      ],
      [
        "fonts/Inter_24pt-ExtraLight.ttf",
        "sha256:777553c7d0af20b4efb9d765093738c598fabb57f01be8f10294a15864a528af"
      ],
      [
        "fonts/Inter_24pt-ExtraLightItalic.ttf",
        "sha256:536d73f1bd2eb052dc5b8ce2fefc95c8b95654067a9f4e09dd21b910fa8f7503"
      ],
      [
        "fonts/Inter_24pt-Italic.ttf",
        "sha256:ac395f7b58c68d2de44cd8e24ced00cf4ec6d4909230a2715751060f43537f06"
      ],
      [
        "fonts/Inter_24pt-Light.ttf",
        "sha256:4af699ea5add0ac0bdefa3a43b0df698e2c0055a445a1c29267525d8eb7862b7"
      ],
      [
        "fonts/Inter_24pt-LightItalic.ttf",
        "sha256:7b26e96fd693cac9aca570ca6b0ece9977f4ddc360fcf8f223872232f2659389"
      ],
      [
        "fonts/Inter_24pt-Medium.ttf",
        "sha256:fa6b009d7b921ccd070b8d039da23b5663e1a87600a179c0512c347565998ac5"
      ],
      [
        "fonts/Inter_24pt-MediumItalic.ttf",
        "sha256:13522fa9e5a7a213556a5443a95c9446898abe4acf1faf1f5a36e99cc0bd832a"
      ],
      [
        "fonts/Inter_24pt-Regular.ttf",
        "sha256:d2a4911506ea4e124a47ca044e5e79f671ddf8f1a55f1ab9a56c58d088124b63"
      ],
      [
        "fonts/Inter_24pt-SemiBold.ttf",
        "sha256:10238d4c2f85914e3899177426840bde80b078a612903066cf5c9afd17dbf023"
      ],
      [
        "fonts/Inter_24pt-SemiBoldItalic.ttf",
        "sha256:f9feb54d251f4b7355713b76e1471ac0fcba955effb77600172920ff4645d4f8"
      ],
      [
        "fonts/Inter_24pt-Thin.ttf",
        "sha256:5e95f88c9b42b19dee900a8baaba9e4cba90de7aaa4f5c31f6493d70754fd02f"
      ],
      [
        "fonts/Inter_24pt-ThinItalic.ttf",
        "sha256:a474aed27868124ed81a4a6cf0212b36498457e6d0e3baee5b9b9467ed1e63f0"
      ],
      [
        "fonts/Inter_28pt-Black.ttf",
        "sha256:6851375f42bc73da34cbeed07fc5f07dfcfbe7a47c1923c0f9d6d21d07cb3793"
      ],
      [
        "fonts/Inter_28pt-BlackItalic.ttf",
        "sha256:61ac30c6d5760473d9f32aa87dc593393315214ffa985070dd2a547dd8f25c8d"
      ],
      [
        "fonts/Inter_28pt-Bold.ttf",
        "sha256:ceec73bdfc78d352bcc222b9ac28e752a20b4a339daefc69bc67f49380425c0c"
      ],
      [
        "fonts/Inter_28pt-BoldItalic.ttf",
        "sha256:4860316543350903cafa53b3ff6a3f7014d1d718c815602e5474b05b9c938ef1"
      ],
      [
        "fonts/Inter_28pt-ExtraBold.ttf",
        "sha256:e6242112f3598ff79b69030890e796bd39e31e2d5c386ae5466dc0f81f21e22e"
      ],
      [
        "fonts/Inter_28pt-ExtraBoldItalic.ttf",
        "sha256:0e496ce18ab30d1fd74104ea6bbb2ed5ca1e27293aa5d559620cbf6b6888ebb8"
      ],
      [
        "fonts/Inter_28pt-ExtraLight.ttf",
        "sha256:ada5c3d41a048ade347dd074da81093943e4fc06e8430baf9c4ef41f3625db4a"
      ],
      [
        "fonts/Inter_28pt-ExtraLightItalic.ttf",
        "sha256:125e44fb017691c676c75e4190685a6e1720fadf03604adf14621eaad4a7535d"
      ],
      [
        "fonts/Inter_28pt-Italic.ttf",
        "sha256:d60df0083afeb9970b7d619e7c96831b73c22dd39bfaa14821cf921163306d0f"
      ],
      [
        "fonts/Inter_28pt-Light.ttf",
        "sha256:4c260d198b8782036bc0a332dbb59cb878fae386fbb173562e44997cb9d3865c"
      ],
      [
        "fonts/Inter_28pt-LightItalic.ttf",
        "sha256:90196c7bfb5f9668d195256bb008ac689d861d6bfdba2b0f820874ff619cc61b"
      ],
      [
        "fonts/Inter_28pt-Medium.ttf",
        "sha256:4367e46e4e05e8bcd1b5a8f94e6e4899d1923219102fd99cf4094ae21fac5a25"
      ],
      [
        "fonts/Inter_28pt-MediumItalic.ttf",
        "sha256:4f83cfe08ee1e7c572d399b9bfa8b1b6cf4cda299db315b5dc474a31451d64f8"
      ],
      [
        "fonts/Inter_28pt-Regular.ttf",
        "sha256:3081ede8389f3516e8616d2b2fe60cac639b341640dff0250d253d3aac5e613f"
      ],
      [
        "fonts/Inter_28pt-SemiBold.ttf",
        "sha256:cedce7a9bfdea18077a12cda546db5683e7763b7a3a876b75a52c7eef11cecb2"
      ],
      [
        "fonts/Inter_28pt-SemiBoldItalic.ttf",
        "sha256:4d5b82d5da276c19a17c7f8eae13f9abb7e119756ef5d2768a6db1a1e1bc22d6"
      ],
      [
        "fonts/Inter_28pt-Thin.ttf",
        "sha256:bf4c2cbfab6095a89bffe3d1496388f895864097d088c922afc613b458215e78"
      ],
      [
        "fonts/Inter_28pt-ThinItalic.ttf",
        "sha256:3de18d90a10c6bda8ce01f2779d74ff37f966024174a276b6df61d533ecb4030"
      ],
      [
        "fonts/Inter-Bold.ttf",
        "sha256:0956349169c20960ed9a21730d6ac034def798feb1e6aae99949432d8b298f21"
      ],
      [
        "fonts/Inter-Italic-VariableFont_opsz,wght.ttf",
        "sha256:6136f73372fedc37b80fd1a8ec3e21734073ff17376f3672718f186779672e7a"
      ],
      [
        "fonts/Inter-Regular.ttf",
        "sha256:ed89da588a18b0108d89ed5f649f4e9963e3b60f702db6257e8e1f3d87a7b518"
      ],
      [
        "fonts/Inter-VariableFont_opsz,wght.ttf",
        "sha256:0be2399ea925f1f83ff974764761da9860ec50742ed29a5d4c1ffd0c5c7ac3a8"
      ],
      [
        "fonts/JetBrainsMono-Bold.woff2",
        "sha256:c503cc5ec5f8b2c7666b7ecda1adf44bd45f2e6579b2eba0fc292150416588a2"
      ],
      [
        "fonts/JetBrainsMono-BoldItalic.woff2",
        "sha256:3a013466c0eee979fb9d42c2d7a8887cd3645dc8b897cfc5b71781cf982efc5a"
      ],
      [
        "fonts/JetBrainsMono-ExtraBold.woff2",
        "sha256:88097a36a292c145a14394f1fd5133f76b9a3d6fdb133834b2c94a3db61dd39a"
      ],
      [
        "fonts/JetBrainsMono-ExtraBoldItalic.woff2",
        "sha256:67718afd5e93925277efb878127107f0ff668059ef5fd799fb31ed12aaae7a96"
      ],
      [
        "fonts/JetBrainsMono-ExtraLight.woff2",
        "sha256:e7964fc553a794d00167f168dc174fdd19b083c30ad213bfc2e6a95876912a44"
      ],
      [
        "fonts/JetBrainsMono-ExtraLightItalic.woff2",
        "sha256:c43d0dd87523c65879334d43651d3fb1815ca1d18d27507356e6704322d63b79"
      ],
      [
        "fonts/JetBrainsMono-Italic.woff2",
        "sha256:cb6a1b246318ed3885d7dffa14a2609297fe80e9b8e500bea33b52fa312a36a4"
      ],
      [
        "fonts/JetBrainsMono-Light.woff2",
        "sha256:43eb798d59b557c3d87c1402ce684b3fda1ad66bf7ec8021b0a43dc31ad9c572"
      ],
      [
        "fonts/JetBrainsMono-LightItalic.woff2",
        "sha256:49c50b344b458c1322d859f4f0d9db7f770533c1dbdab31defa0987c29925b9b"
      ],
      [
        "fonts/JetBrainsMono-Medium.woff2",
        "sha256:086c48dfbea9ddaff1320f7e09399b8e2924e88ce67453721255db3bdbb5a353"
      ],
      [
        "fonts/JetBrainsMono-MediumItalic.woff2",
        "sha256:1c9b7a62ee6c3f77c82982a3d0ab7ead8805f5e67ccfc1942037fc65f398f22b"
      ],
      [
        "fonts/JetBrainsMono-Regular.woff2",
        "sha256:a9cb1cd82332b23a47e3a1239d25d13c86d16c4220695e34b243effa999f45f2"
      ],
      [
        "fonts/JetBrainsMono-SemiBold.woff2",
        "sha256:918edad542a1da608fd2ba8daebaff9ac802309103fe760eed465b8b4e47faf1"
      ],
      [
        "fonts/JetBrainsMono-SemiBoldItalic.woff2",
        "sha256:07daacf7fc1956b5b68d902ab4763a062b196a3665d713e54bff066c667c0674"
      ],
      [
        "fonts/JetBrainsMono-Thin.woff2",
        "sha256:01c7c4cd01380e75fb1b5ff9900508afcd89a83d0b0e6f70e96ede53183ab53a"
      ],
      [
        "fonts/JetBrainsMono-ThinItalic.woff2",
        "sha256:c261d07880deb91518e190c19816ddc93a69bf4539b8486cad316b6ed59a065d"
      ],
      [
        "fonts/routed-gothic-italic.ttf",
        "sha256:2d3c4ab3b03cfc77c768158e97efecfbd40d68fdc8c5049346244665efff939d"
      ],
      [
        "fonts/routed-gothic.ttf",
        "sha256:0bb69e4a35bffae221e576957b70735e5eee819d9141781eb4cb79042e8e4c33"
      ],
      [
        "fonts/SourceSerif4_18pt-Black.ttf",
        "sha256:c5ac0c77b559061e6205edac59ce1d465678815d7733a59ab5225a3994b3aa95"
      ],
      [
        "fonts/SourceSerif4_18pt-BlackItalic.ttf",
        "sha256:28650a349cc32419ad518d725aea96dcd9ad850573da4b1e9e26f306aadf6618"
      ],
      [
        "fonts/SourceSerif4_18pt-Bold.ttf",
        "sha256:037136265648307ed1feeb825d312d680add9ff59b0b658c09917f99f01e4f53"
      ],
      [
        "fonts/SourceSerif4_18pt-BoldItalic.ttf",
        "sha256:bab6f00d6fe6e5eec7a121380e2d5137d5828f4e99f2c423497cecaad4bc5800"
      ],
      [
        "fonts/SourceSerif4_18pt-ExtraBold.ttf",
        "sha256:e9532c8ea49ccb2be33f2e12194414f102214c240cd8e7e516870d4377421ac1"
      ],
      [
        "fonts/SourceSerif4_18pt-ExtraBoldItalic.ttf",
        "sha256:37153f369267af87b381f74bc9f2644a9650fab34f6ce22da3d1e5428a0ca37a"
      ],
      [
        "fonts/SourceSerif4_18pt-ExtraLight.ttf",
        "sha256:4387b01fb885e9503b571a0cc4f206551197a0570e8c21d23a88cb29f43caa62"
      ],
      [
        "fonts/SourceSerif4_18pt-ExtraLightItalic.ttf",
        "sha256:3a5683bf8ea032384d4624f0168782eae724bb761ed54ab15d4d565942d283a5"
      ],
      [
        "fonts/SourceSerif4_18pt-Italic.ttf",
        "sha256:654c430d8121f01f827f0c1634306a454c055fc11ac48f480528b36e68783ade"
      ],
      [
        "fonts/SourceSerif4_18pt-Light.ttf",
        "sha256:a4d9bed7947026a939da0e3c97b0383c6d46d522a115bbe7cd60007a6fcd66d0"
      ],
      [
        "fonts/SourceSerif4_18pt-LightItalic.ttf",
        "sha256:40780e47b8588d485e2fd87d8836bfddbcf684815fd91b727bb2ce964f9a7753"
      ],
      [
        "fonts/SourceSerif4_18pt-Medium.ttf",
        "sha256:1ebaf4c4c30797252537ea1d9700b5bfd46c035ab08d9a0345c21a27a89d18c3"
      ],
      [
        "fonts/SourceSerif4_18pt-MediumItalic.ttf",
        "sha256:d402ecd14a4e1932b15a30d65725066f2c7e5c91e3a9d9f5fdc9d20634950a42"
      ],
      [
        "fonts/SourceSerif4_18pt-Regular.ttf",
        "sha256:f7c2dffa4d6d3d59b97414f06dfd1e2110280a6dd19911c5deb947f524cdac95"
      ],
      [
        "fonts/SourceSerif4_18pt-SemiBold.ttf",
        "sha256:4c41c04cffdb5d9cd25479e1fad294d10e6abe9c641b890f997afc34df6aea35"
      ],
      [
        "fonts/SourceSerif4_18pt-SemiBoldItalic.ttf",
        "sha256:ec94bbe40e82669d302e26b1ec46e0e947fe63a59ad649a19c35cae57cd6e614"
      ],
      [
        "fonts/SourceSerif4_36pt-Black.ttf",
        "sha256:6c47a8821366eae553afa519027207c824801204190045030dd00b27c2956b24"
      ],
      [
        "fonts/SourceSerif4_36pt-BlackItalic.ttf",
        "sha256:fb9c84243d9487fecebdea45ba16f5a0b7515393bd35b4ee365bd2bb25184e09"
      ],
      [
        "fonts/SourceSerif4_36pt-Bold.ttf",
        "sha256:b24bff185008f7a67504b5e8273abeb0657e98b576fd09c72b8aea4ca2bfdc76"
      ],
      [
        "fonts/SourceSerif4_36pt-BoldItalic.ttf",
        "sha256:09000a56ff31afc0f3a9baeea97ff78fabc0b84acf71eb3f9a20bada5a56ee69"
      ],
      [
        "fonts/SourceSerif4_36pt-ExtraBold.ttf",
        "sha256:51aabc2c5c9394a2490fda83f24cfb5979afb69012925f2223078fde0221a5a6"
      ],
      [
        "fonts/SourceSerif4_36pt-ExtraBoldItalic.ttf",
        "sha256:76ee37b08543f0163469770448ccbd4cd2492a4dcf636e48c93d545b8ffca550"
      ],
      [
        "fonts/SourceSerif4_36pt-ExtraLight.ttf",
        "sha256:793c56b30ffd4e1d237f1d3e618cafe652b441cf20ca5b06adf2f37619674887"
      ],
      [
        "fonts/SourceSerif4_36pt-ExtraLightItalic.ttf",
        "sha256:a3e767d1c46663adeca9c11a57cccce9a7966bb55a62311e411ebc5cd6207606"
      ],
      [
        "fonts/SourceSerif4_36pt-Italic.ttf",
        "sha256:5218caafdbd16cbf277b7f34b950ee4fa8eb9c23ce502da116bae6c50c5c6850"
      ],
      [
        "fonts/SourceSerif4_36pt-Light.ttf",
        "sha256:a9b8bcd2e7c1bf8db17844a78f7c5b29449b95d3be86a8f960e8dbc75667a8eb"
      ],
      [
        "fonts/SourceSerif4_36pt-LightItalic.ttf",
        "sha256:497dd938b3c2a68739615a1d4f6afa1d9640c18a36ced692474d35571ba4f5c2"
      ],
      [
        "fonts/SourceSerif4_36pt-Medium.ttf",
        "sha256:461976b508ac423b5021858caeab65d6e0994443bfafe89f9c1b9ecf3d2f99b2"
      ],
      [
        "fonts/SourceSerif4_36pt-MediumItalic.ttf",
        "sha256:7a9a002ee10e64294378202c60eb50b9f8d233adeee1b882cac760564deae926"
      ],
      [
        "fonts/SourceSerif4_36pt-Regular.ttf",
        "sha256:de53e716597dfa6556a8860c0147c98c4dcceaeec779d14923e1f1365fa21cac"
      ],
      [
        "fonts/SourceSerif4_36pt-SemiBold.ttf",
        "sha256:dbd31a823e097a3e1f433f1cd6bce68d634a11cd49369ee0ab024bfa8911d5d5"
      ],
      [
        "fonts/SourceSerif4_36pt-SemiBoldItalic.ttf",
        "sha256:93da170ad380a1cf17952f8c289af63c65f902e307e1b886f577e46d6261b64e"
      ],
      [
        "fonts/SourceSerif4_48pt-Black.ttf",
        "sha256:3ba63917ecf02a0b772007cf0392a6f2915118a9d18fa28bbf6a8e4affda86a5"
      ],
      [
        "fonts/SourceSerif4_48pt-BlackItalic.ttf",
        "sha256:cb08626f4871a1086d82ead87f377e0f4782c6459b8632bdfd3ac42e460f5350"
      ],
      [
        "fonts/SourceSerif4_48pt-Bold.ttf",
        "sha256:843170686aad779d995fe03c54e0764ee99a2afe121c61be2e69fc9d07614945"
      ],
      [
        "fonts/SourceSerif4_48pt-BoldItalic.ttf",
        "sha256:7810b0c248c70e5311d308f8cc7bb7f9efed41e6c1f9792a9cec3b67ee02709c"
      ],
      [
        "fonts/SourceSerif4_48pt-ExtraBold.ttf",
        "sha256:32f02e081220998114bcff947db49587fcce6ca4e5ba0f7632db4d4bbb62e0f0"
      ],
      [
        "fonts/SourceSerif4_48pt-ExtraBoldItalic.ttf",
        "sha256:2c0c513763f2b61198f2e3d6f87e397106b373efc78a1b0b76534c1705666ea8"
      ],
      [
        "fonts/SourceSerif4_48pt-ExtraLight.ttf",
        "sha256:3f2003a44b3591e5e14efea87e7ee14a652bdefd712d029a3eb9328c1e4defce"
      ],
      [
        "fonts/SourceSerif4_48pt-ExtraLightItalic.ttf",
        "sha256:a10d824a3eb1e2b796c1036ef61f73c5d0f9585bef127dd7465b56957ec095bc"
      ],
      [
        "fonts/SourceSerif4_48pt-Italic.ttf",
        "sha256:988f7bbddd5c9b9ed5c535e7a70060f074a399fd9ceeebe7315a45d01c205337"
      ],
      [
        "fonts/SourceSerif4_48pt-Light.ttf",
        "sha256:7dc3fcc224f9da29336e38a674e64de1b8a8a9d39546eb9c72f78f73a6442dde"
      ],
      [
        "fonts/SourceSerif4_48pt-LightItalic.ttf",
        "sha256:4bb50b4bc327f7656c56574f52b334a5306a6841df88f223d7ac18c5e27013fd"
      ],
      [
        "fonts/SourceSerif4_48pt-Medium.ttf",
        "sha256:69cfe89dd4be6656e16e2f3a088713c1ac69e5d56369f8d4c71a523a56a1b719"
      ],
      [
        "fonts/SourceSerif4_48pt-MediumItalic.ttf",
        "sha256:ae4082505b4f771221e6b55bf17ecc4d97d8c2223ec8b15df20c5afdbc6aa76a"
      ],
      [
        "fonts/SourceSerif4_48pt-Regular.ttf",
        "sha256:7c7f0104ce2f9385ad814da642190ac7b71278cf0d055f2b5d35bb916bf4c22f"
      ],
      [
        "fonts/SourceSerif4_48pt-SemiBold.ttf",
        "sha256:9160f51fec84774d0308e2853b6197800ba51b0bf6702920a6664c93b678fda3"
      ],
      [
        "fonts/SourceSerif4_48pt-SemiBoldItalic.ttf",
        "sha256:b5c238ece0cbe29066e5a270a3940a569060127589534e45f6ecff9ea5389dd2"
      ],
      [
        "fonts/SourceSerif4-Black.ttf",
        "sha256:08cf2880afb1e5724c7117154227f6924c57e28bd689cf40be89b990ccabd29c"
      ],
      [
        "fonts/SourceSerif4-BlackItalic.ttf",
        "sha256:12b6dc142b90cd03fe769064c6a8683ab6f2255d01bd182a403d49139b00455c"
      ],
      [
        "fonts/SourceSerif4-Bold.ttf",
        "sha256:162a20188bb5c72582b77ca1c3a03480b743695b1c3c04dd0d79ead4e74f4533"
      ],
      [
        "fonts/SourceSerif4-BoldItalic.ttf",
        "sha256:e22a3787d4ee1fe51b331b4bcb342fcb4451424065e862e5569c5fd8c8706554"
      ],
      [
        "fonts/SourceSerif4-ExtraBold.ttf",
        "sha256:f83f0b7a50ac0ac09934205ab46cc9637cf8a4f0c6ccde31b30e4cd449710869"
      ],
      [
        "fonts/SourceSerif4-ExtraBoldItalic.ttf",
        "sha256:89dd5ac66ff4747a9d3623d571f88dc29dd6c5f0ea0048b2b274a5edf290f45f"
      ],
      [
        "fonts/SourceSerif4-ExtraLight.ttf",
        "sha256:b8024d6f66f501d2eda47657a186ff970f67bde86896c3b400b24d7e0eb2e7e3"
      ],
      [
        "fonts/SourceSerif4-ExtraLightItalic.ttf",
        "sha256:e09198b2a688768cf45d6768d4d250dddd53fdc19b4990c24a4adcb81235196d"
      ],
      [
        "fonts/SourceSerif4-Italic.ttf",
        "sha256:8abc06ebcf3a84d6e18763fad2fd237c9149104f16963f459c8763390048aff2"
      ],
      [
        "fonts/SourceSerif4-Light.ttf",
        "sha256:7ee4c600c46fa6e0f25362464a3265a240befe02d384ccf78d2ffbce6c48686f"
      ],
      [
        "fonts/SourceSerif4-LightItalic.ttf",
        "sha256:61b1e40a2119fb206a386fe35056985fbb567f7a7a00c2a8555c546df7a1be50"
      ],
      [
        "fonts/SourceSerif4-Medium.ttf",
        "sha256:7dba2003fd01cbbbb3e2cfa3f3d34e4a7893c0a4ed253bc9fca82e1aec5196e6"
      ],
      [
        "fonts/SourceSerif4-MediumItalic.ttf",
        "sha256:0249812697a0df3d6b594058db8e2691fdd1936d5a4675d399d70c541af4c711"
      ],
      [
        "fonts/SourceSerif4-Regular.ttf",
        "sha256:d47da11c5f55f031d9ec54c3172865d76009b2cbab5c706dfa73866b00096639"
      ],
      [
        "fonts/SourceSerif4-SemiBold.ttf",
        "sha256:d31cd1fb273e5399efc04691e9ac14b581eae836d783f6cf3c560225ebcf95c0"
      ],
      [
        "fonts/SourceSerif4-SemiBoldItalic.ttf",
        "sha256:bb932452a5151025957b5df1d7c38c6a931505c4de3515ed0068e75d40a7dc4b"
      ],
      [
        "fonts/SpaceGrotesk-Bold.ttf",
        "sha256:8fb63865c6afd083723dc1775548306b7751f20397bebcb79646032c598c81b9"
      ],
      [
        "fonts/SpaceGrotesk-Light.ttf",
        "sha256:4ea1b1687f9c1994228e842ef35941c72f125e97da80dacdcbecd9184d0ae185"
      ],
      [
        "fonts/SpaceGrotesk-Medium.ttf",
        "sha256:d8135bce6603398f3d0cdb478a018d7fa869b0168d037a9408cad23e030bfa7a"
      ],
      [
        "fonts/SpaceGrotesk-Regular.ttf",
        "sha256:637578d47b0e70e02b3eb5056847dd9add17bd683234d28f5d11a6cf66ff2725"
      ],
      [
        "fonts/SpaceGrotesk-SemiBold.ttf",
        "sha256:279a5d22b8ab377f41706af566610667db3941b069b50187b98af09ca3b08f91"
      ],
      [
        "fonts/SpaceGrotesk-VariableFont_wght.ttf",
        "sha256:697a7905c71f7c61d071648bc73449541796af865b51c86a672795f3b452b142"
      ]
    ],
    "coverage": "IR-named files and public fonts; dynamically selected assets unqualified"
  },
  "renderProfile": {
    "ratio": "1x1",
    "quality": "social",
    "activeBrandId": "zero-employee",
    "mirrorSafeByKey": {
      "mator/default": false
    },
    "noMotionResidual": false,
    "authoredCharacterEffectsOnly": false,
    "experimentalArticulated": true,
    "coverDesign": null,
    "actionsDigest": "sha256:44136fa355b3678a1146ad16f7e8649e94fb4fc21fe77e8310c060f61caaff8a"
  },
  "rendererTuple": {
    "node": "v24.19.0",
    "platform": "darwin",
    "architecture": "arm64",
    "browserDigest": "sha256:b469d05c698ccf9f4ae3dc43fb194fbdcf56f9da1fc46dcc19f2bf9fe2aa20b8",
    "qualification": "UNKNOWN"
  },
  "provenance": "incomplete",
  "unavailable": [
    "dynamic-asset-closure",
    "D5-paint-qualification"
  ]
}
```

## Output and trace

```json
{
  "output": {
    "file": "992-fixture-walking-contact_1x1_social_articulated-experimental.mp4",
    "digest": "sha256:9068971d95162665494ad17e1b6355dc91455a789dc1e3cc628692e2bb34ac4a"
  },
  "trace": {
    "file": "trace.ndjson",
    "digest": "sha256:ee29dc5745a749042afe4ddcbeac9ab4095cde8bc54b51fc9b74a52da2b03e55",
    "frames": 360,
    "frameCount": 360,
    "fps": 30,
    "width": 1080,
    "height": 1080,
    "coverage": "composition-full; dispatcher-fields-partial"
  },
  "packetKey": "6d0d5194197eeed7eb6e9a6f0b316ec6f0cde53d9b5a3a2ea8ed9310f8a97a2f",
  "analyzerDigest": "sha256:9601f64ccbfe37ad0ad450dade496e86524fc3de4405ef50dc01f9d2a63322ab",
  "comparison": {
    "status": "pass",
    "changedFrames": [],
    "referenceDigest": "sha256:2e36390f5659250d218f6dd462808d7a9919578435a82d12c346025943981022",
    "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
  }
}
```

## All captured performance results

```json
[
  {
    "entity": "articulated:travel-01/performer",
    "frames": 60,
    "rootDistancePixels": 160,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 202.38216156305594,
        "peakSpeedPixelsPerSecond": 250.59928172283438
      },
      "right-sole": {
        "distancePixels": 197.6711839810586,
        "peakSpeedPixelsPerSecond": 216.33307652784077
      },
      "head-origin": {
        "distancePixels": 160,
        "peakSpeedPixelsPerSecond": 120
      },
      "head-forward": {
        "distancePixels": 160,
        "peakSpeedPixelsPerSecond": 120
      },
      "gesture-tip": {
        "distancePixels": 160,
        "peakSpeedPixelsPerSecond": 120
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "left-first-step",
        "kind": "stance",
        "momentId": "travel-01",
        "sourceLine": 26,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "left-first-step",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            16
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          310,
          784
        ],
        "referenceFrame": 0,
        "maximumDistancePixels": 5.684341886080802e-14,
        "worstFrame": 1,
        "tolerancePixels": 0.5,
        "frames": [
          0,
          15
        ]
      },
      {
        "id": "right-first-step",
        "kind": "stance",
        "momentId": "travel-01",
        "sourceLine": 26,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "right-first-step",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            15,
            31
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          540,
          784
        ],
        "referenceFrame": 15,
        "maximumDistancePixels": 0,
        "worstFrame": 15,
        "tolerancePixels": 0.5,
        "frames": [
          15,
          30
        ]
      },
      {
        "id": "left-second-step",
        "kind": "stance",
        "momentId": "travel-01",
        "sourceLine": 26,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "left-second-step",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            30,
            46
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          420,
          784
        ],
        "referenceFrame": 30,
        "maximumDistancePixels": 0,
        "worstFrame": 30,
        "tolerancePixels": 0.5,
        "frames": [
          30,
          45
        ]
      },
      {
        "id": "right-arrival",
        "kind": "stance",
        "momentId": "travel-01",
        "sourceLine": 26,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "right-arrival",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            45,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 45,
        "maximumDistancePixels": 0,
        "worstFrame": 45,
        "tolerancePixels": 0.5,
        "frames": [
          45,
          59
        ]
      },
      {
        "id": "left-arrival",
        "kind": "stance",
        "momentId": "travel-01",
        "sourceLine": 26,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "left-arrival",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            55,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 55,
        "maximumDistancePixels": 0,
        "worstFrame": 55,
        "tolerancePixels": 0.5,
        "frames": [
          55,
          59
        ]
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  },
  {
    "entity": "articulated:plant-turn-02/performer",
    "frames": 60,
    "rootDistancePixels": 0,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "right-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-origin": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-forward": {
        "distancePixels": 15.999790285993694,
        "peakSpeedPixelsPerSecond": 53.20241976888867
      },
      "gesture-tip": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1711,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 60,
        "maximumDistancePixels": 0,
        "worstFrame": 60,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      },
      {
        "id": "plant-right-sole",
        "kind": "stance",
        "momentId": "plant-turn-02",
        "sourceLine": 1711,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "plant-right-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 60,
        "maximumDistancePixels": 0,
        "worstFrame": 60,
        "tolerancePixels": 0.5,
        "frames": [
          60,
          119
        ]
      },
      {
        "id": "attend-mark",
        "kind": "gaze",
        "momentId": "plant-turn-02",
        "sourceLine": 1711,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "attend-mark",
          "actorRef": "performer",
          "kind": "gaze",
          "frames": [
            30,
            60
          ],
          "originAnchorRef": "head-origin",
          "directionAnchorRef": "head-forward",
          "target": [
            930,
            370
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0.14922342859813517,
        "worstFrame": 90,
        "toleranceDegrees": 1,
        "frames": [
          90,
          119
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "plant-turn-02",
        "sourceLine": 1711,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "carry-pose",
          "actorRef": "performer",
          "kind": "carry",
          "fromMoment": "travel-01",
          "fromActor": "performer",
          "anchorRefs": [
            "left-sole",
            "right-sole",
            "head-forward",
            "gesture-tip"
          ],
          "maxJumpPixels": 0.5,
          "maxVelocityDeltaPixelsPerSecond": 1
        },
        "status": "pass",
        "frames": [
          58,
          59,
          60,
          61
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  },
  {
    "entity": "articulated:gesture-03/performer",
    "frames": 60,
    "rootDistancePixels": 0,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "right-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-origin": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-forward": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "gesture-tip": {
        "distancePixels": 140.78174214250046,
        "peakSpeedPixelsPerSecond": 204.78213534147443
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "gesture-03",
        "sourceLine": 3269,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 120,
        "maximumDistancePixels": 0,
        "worstFrame": 120,
        "tolerancePixels": 0.5,
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "plant-right-sole",
        "kind": "stance",
        "momentId": "gesture-03",
        "sourceLine": 3269,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "plant-right-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 120,
        "maximumDistancePixels": 0,
        "worstFrame": 120,
        "tolerancePixels": 0.5,
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "attend-mark",
        "kind": "gaze",
        "momentId": "gesture-03",
        "sourceLine": 3269,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "attend-mark",
          "actorRef": "performer",
          "kind": "gaze",
          "frames": [
            0,
            60
          ],
          "originAnchorRef": "head-origin",
          "directionAnchorRef": "head-forward",
          "target": [
            930,
            370
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0.14922342859813517,
        "worstFrame": 120,
        "toleranceDegrees": 1,
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "emphasize-here",
        "kind": "gesture-stress",
        "momentId": "gesture-03",
        "sourceLine": 3269,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "emphasize-here",
          "actorRef": "performer",
          "kind": "gesture-stress",
          "frames": [
            0,
            60
          ],
          "anchorRef": "gesture-tip",
          "axis": [
            0,
            -1
          ],
          "stressFrames": [
            27,
            34
          ],
          "maxOffsetFrames": 2,
          "minExcursionPixels": 50,
          "provenance": "Authored emphasis window for Here at 0.9\u20131.133 s; not an acoustic stress estimate"
        },
        "status": "pass",
        "apexFrames": [
          150
        ],
        "excursionPixels": 74.0494466630949,
        "maximumOffsetFrames": 0,
        "stressFrames": [
          147,
          154
        ],
        "provenance": "Authored emphasis window for Here at 0.9\u20131.133 s; not an acoustic stress estimate",
        "scope": "Declared stress window; not measured acoustic or perceived stress",
        "frames": [
          120,
          179
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "gesture-03",
        "sourceLine": 3269,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "carry-pose",
          "actorRef": "performer",
          "kind": "carry",
          "fromMoment": "plant-turn-02",
          "fromActor": "performer",
          "anchorRefs": [
            "left-sole",
            "right-sole",
            "head-forward",
            "gesture-tip"
          ],
          "maxJumpPixels": 0.5,
          "maxVelocityDeltaPixelsPerSecond": 1
        },
        "status": "pass",
        "frames": [
          118,
          119,
          120,
          121
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  },
  {
    "entity": "articulated:carry-04/performer",
    "frames": 60,
    "rootDistancePixels": 0,
    "anchorTravel": {
      "left-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "right-sole": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-origin": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "head-forward": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      },
      "gesture-tip": {
        "distancePixels": 0,
        "peakSpeedPixelsPerSecond": 0
      }
    },
    "status": "unknown",
    "contracts": [
      {
        "id": "plant-left-sole",
        "kind": "stance",
        "momentId": "carry-04",
        "sourceLine": 4974,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "plant-left-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "left-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          470,
          784
        ],
        "referenceFrame": 180,
        "maximumDistancePixels": 0,
        "worstFrame": 180,
        "tolerancePixels": 0.5,
        "frames": [
          180,
          239
        ]
      },
      {
        "id": "plant-right-sole",
        "kind": "stance",
        "momentId": "carry-04",
        "sourceLine": 4974,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "plant-right-sole",
          "actorRef": "performer",
          "kind": "stance",
          "frames": [
            0,
            60
          ],
          "anchorRef": "right-sole",
          "support": "first-frame",
          "maxDistancePixels": 0.5
        },
        "status": "pass",
        "mode": "drift",
        "referencePoint": [
          610,
          784
        ],
        "referenceFrame": 180,
        "maximumDistancePixels": 0,
        "worstFrame": 180,
        "tolerancePixels": 0.5,
        "frames": [
          180,
          239
        ]
      },
      {
        "id": "attend-mark",
        "kind": "gaze",
        "momentId": "carry-04",
        "sourceLine": 4974,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "attend-mark",
          "actorRef": "performer",
          "kind": "gaze",
          "frames": [
            0,
            60
          ],
          "originAnchorRef": "head-origin",
          "directionAnchorRef": "head-forward",
          "target": [
            930,
            370
          ],
          "maxAngleDegrees": 1
        },
        "status": "pass",
        "maximumAngleDegrees": 0.14922342859813517,
        "worstFrame": 180,
        "toleranceDegrees": 1,
        "frames": [
          180,
          239
        ]
      },
      {
        "id": "carry-pose",
        "kind": "carry",
        "momentId": "carry-04",
        "sourceLine": 4974,
        "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/992-fixture-walking-contact.md",
        "contract": {
          "id": "carry-pose",
          "actorRef": "performer",
          "kind": "carry",
          "fromMoment": "gesture-03",
          "fromActor": "performer",
          "anchorRefs": [
            "left-sole",
            "right-sole",
            "head-forward",
            "gesture-tip"
          ],
          "maxJumpPixels": 0.5,
          "maxVelocityDeltaPixelsPerSecond": 1
        },
        "status": "pass",
        "frames": [
          178,
          179,
          180,
          181
        ],
        "measurements": [
          {
            "anchor": "left-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "right-sole",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "head-forward",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          },
          {
            "anchor": "gesture-tip",
            "jumpPixels": 0,
            "velocityDeltaPixelsPerSecond": 0
          }
        ],
        "scope": "Adjacent displayed positions; backward difference on the outgoing side, forward difference on the incoming side; not analytic C0/C1"
      }
    ],
    "scope": "Presented adjacent samples in delivery pixels; not continuous-time or stance-qualified",
    "unqualified": [
      "unasserted intervals and anchors",
      "painted gaze and perceived attention",
      "acoustic stress and natural acting",
      "continuous-time C0/C1 and painted support"
    ]
  }
]
```

## Audio measurements and limits

```json
{
  "status": "unknown",
  "reason": "Measured final mix; delivery target and separated stems not supplied",
  "loudness": {
    "input_i": "-25.22",
    "input_tp": "-5.74",
    "input_lra": "8.90",
    "input_thresh": "-35.66",
    "output_i": "-23.43",
    "output_tp": "-5.53",
    "output_lra": "8.40",
    "output_thresh": "-33.80",
    "normalization_type": "dynamic",
    "target_offset": "-0.57"
  },
  "intelligibility": "not-run",
  "masking": "unknown",
  "file": "audio.wav",
  "digest": "sha256:c00c4de9dc19b5f83a19949f0f6c1f2959ee221db6199c25bf9c87bedd19133d",
  "intervals": [
    {
      "momentId": "gesture-03",
      "sourceLine": 3269,
      "startMs": 4000,
      "endMs": 6000,
      "status": "unknown",
      "rms": 0.09115862325157831,
      "monoSamplePeak": 0.7197054624557495,
      "longestDigitalZeroMs": 0,
      "interpretation": "Final mono mix energy/dropout candidates; neither speech attribution nor clipping certification"
    }
  ]
}
```

## Studio browser journey

```json
{
  "episode": "992-fixture-walking-contact",
  "link": "#evidence=zero-employee/20260921045718/6d0d5194197eeed7eb6e9a6f0b316ec6f0cde53d9b5a3a2ea8ed9310f8a97a2f/30",
  "loadMs": [
    2125.24075,
    855.6682499999997,
    941.8805830000001
  ],
  "frameMs": [
    59.63500000000022,
    53.38612499999999,
    58.874666000000616,
    51.943874999999935,
    53.94854099999975
  ],
  "tabMs": [
    100.97395799999958,
    72.54316699999981,
    92.97500000000036,
    75.46295800000007,
    84.61058400000002
  ],
  "packetRequestsDuringFrameAndTabChanges": 0,
  "pageErrors": [],
  "compactWidth": 332,
  "pageOverflow": 0,
  "machine": {
    "platform": "darwin",
    "release": "25.6.0",
    "arch": "arm64",
    "cpu": "Apple M4 Pro",
    "logicalCpus": 12,
    "memoryBytes": 68719476736,
    "node": "v24.19.0",
    "chromium": "151.0.7922.34"
  },
  "percentiles": {
    "loadMs": {
      "n": 3,
      "p50": 941.8805830000001,
      "p95": 2125.24075
    },
    "frameMs": {
      "n": 5,
      "p50": 53.94854099999975,
      "p95": 59.63500000000022
    },
    "tabMs": {
      "n": 5,
      "p50": 84.61058400000002,
      "p95": 100.97395799999958
    }
  },
  "environment": "local Vite development, three document loads (first then warm), five frame/tab samples; not a production latency SLO"
}
```

## Visual inspection and limits

The implementer inspected the travel midpoint, decoded movie swing frames 7/22/50, and the Studio desktop evidence screenshot. Feet alternate vertical lift and forward placement; the body stays level, with no knees/hip/weight-transfer model. This is a stylized cutout proof. Foot/body overlap, fixed eyes, crude mouth and the existing square-output 9x16 footer remain visible limitations in this exact render. The footer correction is a separate branch.

These observations do not qualify natural walking, physical balance, painted ground contact, friction, moving supports, listening/intelligibility, or overall artistic quality. The sole anchors are nominal; the stationary supports are declared relative to their first captured frames. No acoustic stress measurement or voice provider was added. The recording reuses the coordinated study's two-second Samantha “Right here” PCM. Unit tests use silence.

Media and screenshots stay in the operator's vault. Remote reviewers can review the complete code and numeric evidence below, but this Markdown does not provide remote pixel/listening inspection. The local evidence directory is `$SA_MEDIA_ROOT/recon/overnight-20260921/walking-contact/`; exact render directories and hashes are above. #721 remains open.

## Complete patch (includes reproduction guide and all new source)

```diff
diff --git a/.gitignore b/.gitignore
index 69fe96ce..24ef8bd6 100644
--- a/.gitignore
+++ b/.gitignore
@@ -247,3 +247,8 @@ packages/image/assets/fonts
 /.episode-cache/993-fixture-coordinated-performance.*.json
 /packages/assets/public/episodes/993-fixture-coordinated-performance.*.json
 /.episode-cache/fixture-coordinated-performance.audio-report.json
+# Local walking-contact study uses the same vault-only speech transport.
+/content/episodes/992-fixture-walking-contact.md
+/.episode-cache/992-fixture-walking-contact.*.json
+/packages/assets/public/episodes/992-fixture-walking-contact.*.json
+/.episode-cache/fixture-walking-contact.audio-report.json
diff --git a/docs/WALKING_CONTACT_STUDY.md b/docs/WALKING_CONTACT_STUDY.md
new file mode 100644
index 00000000..94422461
--- /dev/null
+++ b/docs/WALKING_CONTACT_STUDY.md
@@ -0,0 +1,90 @@
+# Walking-contact study
+
+This experimental follow-up to [the coordinated study](COORDINATED_PERFORMANCE.md)
+authors stance during root travel, not only after arrival. It reuses the existing
+rig, source format, compiler/materializer, renderer and first-frame drift contract.
+It does not introduce an IK solver or qualify a natural gait.
+
+The root moves 160 delivery pixels in the first 45 frames, then holds. Foot-local
+translation counters that motion during each declared stance. The other foot
+swings up by 30 delivery pixels between contacts. The last foot lands at frame 55,
+leaving a stationary interval before the next moment's carry check. This is a
+stylized cutout step with piecewise-linear tracks and a level body.
+
+## Authored contact windows
+
+All windows below are local to the 60-frame travel moment at 30 fps and half-open.
+Landing frames belong to both adjoining support windows where appropriate.
+
+| Contract | Anchor | Frames | Maximum drift |
+| --- | --- | --- | --- |
+| left-first-step | left-sole | [0,16) | 0.5 px |
+| right-first-step | right-sole | [15,31) | 0.5 px |
+| left-second-step | left-sole | [30,46) | 0.5 px |
+| right-arrival | right-sole | [45,60) | 0.5 px |
+| left-arrival | left-sole | [55,60) | 0.5 px |
+
+Every displayed travel frame has at least one declared support foot. These are
+stationary nominal sole anchors, not certified contact with a painted ground or
+a moving support. Swing intervals do not acquire stance verdicts.
+
+All five use `support: first-frame`. The source builder explicitly authors the
+root and local-foot paths; measurements come from the captured world anchors.
+Removing the two authored foot counter-motion tracks while retaining root travel
+makes the first three contracts fail. This distinguishes a translated pose from
+the declared planted-foot step without inferring that either looks natural.
+Missing captured samples remain UNKNOWN.
+
+The subsequent plant/turn, speech/gesture and pose-carry moments are preserved
+from the coordinated study, including its independent gaze mark and tolerances.
+The scene has eighteen contracts in total.
+
+## Reproduction
+
+Supply the same two-second PCM WAVE saying “Right here.” described by the
+coordinated study. The recording and generated source stay outside git.
+
+```sh
+npx tsx packages/episode-materializer/scripts/walking-contact-fixture.ts /path/to/right-here.wav "$SA_MEDIA_ROOT"
+npx dt doctor
+npx dt content-lint --path=content/episodes/992-fixture-walking-contact.md
+npx dt episode-render --episode=992-fixture-walking-contact --ratio=1x1 --experimental-articulated
+npx dt episode-observe --episode=992-fixture-walking-contact --receipt=<exact-run>/receipt.json --json
+npx dt episode-midpoints --episode=992-fixture-walking-contact --ratio=1x1 --experimental-articulated
+```
+
+The builder refuses existing source/audio destinations. The ordinary renderer
+performs compile, materialization and export; the observer consumes that exact
+movie's trace. `episode-midpoints` now forwards the same explicit articulated
+opt-in to the still renderer. Its default remains off. Experimental stills use
+`midpoints-articulated-experimental` and a distinct props filename; they are a
+separate render execution, not decoded proof of the movie. Hold/reveal selection
+is unchanged. Decoded movie frames and the movie's captured anchors remain the
+evidence for the movie.
+
+The focused gate is:
+
+```sh
+npm test -w @sa/render-cli -- src/walking-contact.test.mjs
+npm test -w @ducktyper/cli -- tests/episode-midpoints.test.ts
+```
+
+It checks source-contract preservation through compilation/materialization,
+support coverage and swing height, failure after removing authored foot motion,
+missing-capture refusal and explicit/default-off still opt-in forwarding. Tests
+use silent PCM; they make no audible-speech claim.
+
+## Qualification limits
+
+Natural gait, weight transfer, knees/hips, acceleration smoothness, friction,
+moving supports, painted contact and physical balance remain unqualified. Foot
+and body shapes can overlap; fixed eyes and the crude mouth are unchanged.
+The existing square render still carries the frame's 9×16 label. Neither a
+numeric pass nor a still image establishes convincing walking, intelligibility
+or overall artistic acceptance. The authored stress window remains a declaration,
+not an acoustic measurement.
+
+Review evidence is retained in `$SA_MEDIA_ROOT/recon/overnight-20260921/walking-contact/`
+and published as a flat Markdown review on org issue #721. The packet identifies
+the exact source, run, movie and analyzer, including whether the render's code
+revision was clean or dirty.
diff --git a/packages/cli/src/commands/episode.ts b/packages/cli/src/commands/episode.ts
index 1117d2d4..d5a8d68e 100644
--- a/packages/cli/src/commands/episode.ts
+++ b/packages/cli/src/commands/episode.ts
@@ -401,6 +401,13 @@ export const episodeCommands: CommandDefinition[] = [
         default: "9x16",
         description: "Aspect ratio",
       },
+      {
+        name: "experimental-articulated",
+        type: "boolean",
+        default: false,
+        description:
+          "Opt into articulated stills with UNKNOWN paint qualification.",
+      },
     ],
     examples: ["dt episode-midpoints --episode=foo"],
     related: ["episode-render"],
@@ -432,7 +439,13 @@ export const episodeCommands: CommandDefinition[] = [
             ctx,
             "episode-midpoints",
             "packages/comic-episodes/src/render/still-midpoints.mts",
-            [`--episode=${ep.value}`, `--ratio=${ratio}`],
+            [
+              `--episode=${ep.value}`,
+              `--ratio=${ratio}`,
+              ...(ctx.args["experimental-articulated"]
+                ? ["--experimental-articulated"]
+                : []),
+            ],
             { cwd: path.join(ctx.repoRoot, "packages/comic-episodes") },
           ),
       ]);
diff --git a/packages/cli/tests/episode-midpoints.test.ts b/packages/cli/tests/episode-midpoints.test.ts
new file mode 100644
index 00000000..849389c0
--- /dev/null
+++ b/packages/cli/tests/episode-midpoints.test.ts
@@ -0,0 +1,46 @@
+import path from "node:path";
+import { afterEach, expect, it, vi } from "vitest";
+import { episodeCommands } from "../src/commands/episode";
+import * as run from "../src/run";
+import { ok } from "../src/outcome";
+import type { CommandContext } from "../src/types";
+
+afterEach(() => vi.restoreAllMocks());
+it.each([false, true])(
+  "forwards articulated still opt-in only when explicitly enabled (%s)",
+  async (enabled) => {
+    const materialize = episodeCommands.find(
+      (command) => command.name === "episode-materialize",
+    )!;
+    vi.spyOn(materialize, "handler").mockResolvedValue(ok());
+    const invoke = vi.spyOn(run, "runTsx").mockResolvedValue(ok());
+    const ctx: CommandContext = {
+      repoRoot: path.resolve("../.."),
+      positionals: [],
+      raw: [],
+      args: {
+        episode: "992-fixture-walking-contact",
+        ratio: "1x1",
+        "experimental-articulated": enabled,
+      },
+      global: {
+        json: true,
+        tips: false,
+        dryRun: true,
+        noColor: true,
+        help: false,
+        version: false,
+      },
+    };
+    const outcome = await episodeCommands
+      .find((command) => command.name === "episode-midpoints")!
+      .handler(ctx);
+    expect(outcome.kind).toBe("ok");
+    expect(invoke).toHaveBeenCalledOnce();
+    expect(invoke.mock.calls[0][3]).toEqual([
+      "--episode=992-fixture-walking-contact",
+      "--ratio=1x1",
+      ...(enabled ? ["--experimental-articulated"] : []),
+    ]);
+  },
+);
diff --git a/packages/comic-episodes/src/render/still-midpoints.mts b/packages/comic-episodes/src/render/still-midpoints.mts
index b9a0f49d..d30c0b1b 100644
--- a/packages/comic-episodes/src/render/still-midpoints.mts
+++ b/packages/comic-episodes/src/render/still-midpoints.mts
@@ -47,6 +47,7 @@ import console from "node:console";
 import { fileURLToPath } from "node:url";
 import {
   arg,
+  flag,
   assertRenderOutput,
   ensureRemotionRuntimeReady,
   resolveMediaRootSoft,
@@ -68,12 +69,13 @@ const REPO_ROOT = path.resolve(COMIC_ROOT, "..", "..");
 
 const slug = arg("episode");
 const ratio = arg("ratio", "9x16");
+const experimentalArticulated = flag("experimental-articulated");
 const brand = arg("brand", null);
 if (brand) process.env.SA_ACTIVE_BRAND = brand;
 const { brandId: activeBrandId } = resolveActiveBrand();
 if (!slug) {
   console.error(
-    "Usage: node still-midpoints.mts --episode=<slug> [--ratio=9x16|1x1|4x5]",
+    "Usage: node still-midpoints.mts --episode=<slug> [--ratio=9x16|1x1|4x5] [--experimental-articulated]",
   );
   process.exit(1);
 }
@@ -248,7 +250,13 @@ const mirrorSafeByKey = resolveEpisodeMirrorSafeByKey(stagedAbs);
 // Props JSON — same shape render.mjs writes.
 const cacheDir = path.join(REPO_ROOT, ".episode-cache");
 fs.mkdirSync(cacheDir, { recursive: true });
-const propsFile = path.join(cacheDir, `${slug}.${ratio}.midpoints.props.json`);
+const experimentalSuffix = experimentalArticulated
+  ? "-articulated-experimental"
+  : "";
+const propsFile = path.join(
+  cacheDir,
+  `${slug}.${ratio}.midpoints${experimentalSuffix}.props.json`,
+);
 fs.writeFileSync(
   propsFile,
   JSON.stringify(
@@ -257,6 +265,7 @@ fs.writeFileSync(
       actionsPath: stagedRel.replace(".ir.json", ".actions.json"),
       aspectRatio: ratio,
       mirrorSafeByKey,
+      ...(experimentalArticulated ? { experimentalArticulated: true } : {}),
     },
     null,
     2,
@@ -274,7 +283,7 @@ const mediaRoot = resolveMediaRootSoft();
 const baseOut = mediaRoot
   ? nestedBrandRunOutDir(mediaRoot, activeBrandId, "episodes", slug, nowStamp())
   : path.join(REPO_ROOT, "renders", activeBrandId, "episodes", slug);
-const outDir = path.join(baseOut, "midpoints");
+const outDir = path.join(baseOut, `midpoints${experimentalSuffix}`);
 fs.mkdirSync(outDir, { recursive: true });
 
 console.log(
diff --git a/packages/episode-materializer/scripts/walking-contact-fixture.ts b/packages/episode-materializer/scripts/walking-contact-fixture.ts
new file mode 100644
index 00000000..8a51b3f5
--- /dev/null
+++ b/packages/episode-materializer/scripts/walking-contact-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { walkingContactSource } from "../tests/support/walking-contact-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/walking-contact-fixture.ts <two-second Right here PCM WAVE> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = walkingContactSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/992-fixture-walking-contact/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/992-fixture-walking-contact.md",
+);
+await writeFile(output, source, { flag: "wx" });
+console.log(output);
diff --git a/packages/episode-materializer/tests/support/walking-contact-fixture.ts b/packages/episode-materializer/tests/support/walking-contact-fixture.ts
new file mode 100644
index 00000000..ff9ef97f
--- /dev/null
+++ b/packages/episode-materializer/tests/support/walking-contact-fixture.ts
@@ -0,0 +1,83 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated, PerformanceContract } from "@sa/episode-ir";
+import { coordinatedSource } from "./coordinated-performance-fixture";
+
+/** Alternating ground contacts during travel; not a natural-gait qualification. */
+export function walkingContactSource(source: string, wav: Buffer) {
+  source = coordinatedSource(source, wav);
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as Array<{
+    id: string;
+    articulated: MomentArticulated;
+  }>;
+  const travel = moments[0].articulated;
+  const actor = travel.production.actors[0];
+  const paths: Record<string, Array<[number, number, number]>> = {
+    // Frame, local x, local y. Root travel is -80/-55/-25/0 at 0/15/30/45.
+    // In stance, the foot's local counter-motion holds its world-space mark.
+    "travel-left-foot": [
+      [0, 0, 0],
+      [15, -25, 0],
+      [22.5, -12.5, -15],
+      [30, 0, 0],
+      [45, -25, 0],
+      [50, -12.5, -15],
+      [55, 0, 0],
+      [60, 0, 0],
+    ],
+    "travel-right-foot": [
+      [0, 0, 0],
+      [7.5, 10, -15],
+      [15, 20, 0],
+      [30, -10, 0],
+      [37.5, -5, -15],
+      [45, 0, 0],
+      [60, 0, 0],
+    ],
+  };
+  for (const track of actor.performances[0].tracks) {
+    const keys = paths[track.id];
+    if (!keys) continue;
+    track.keys = keys.map(([frame, x, y], i) => ({
+      id: `contact-key-${i}`,
+      tick: frame * 1600,
+      value: [x, y],
+    }));
+  }
+  const contacts: Array<[string, string, [number, number]]> = [
+    ["left-first-step", "left-sole", [0, 16]],
+    ["right-first-step", "right-sole", [15, 31]],
+    ["left-second-step", "left-sole", [30, 46]],
+    ["right-arrival", "right-sole", [45, 60]],
+    ["left-arrival", "left-sole", [55, 60]],
+  ];
+  travel.performance = contacts.map(
+    ([id, anchorRef, frames]): PerformanceContract => ({
+      id,
+      kind: "stance",
+      actorRef: actor.id,
+      frames,
+      anchorRef,
+      support: "first-frame",
+      maxDistancePixels: 0.5,
+    }),
+  );
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "993"', 'id: "992"')
+    .replace(
+      "slug: fixture-coordinated-performance",
+      "slug: fixture-walking-contact",
+    )
+    .replaceAll(
+      "993-fixture-coordinated-performance/",
+      "992-fixture-walking-contact/",
+    )
+    .replace(
+      "Coordinated travel, attention and spoken gesture study",
+      "Alternating walking contacts and spoken gesture study",
+    );
+}
diff --git a/packages/render-cli/src/walking-contact.test.mjs b/packages/render-cli/src/walking-contact.test.mjs
new file mode 100644
index 00000000..2ed2fcba
--- /dev/null
+++ b/packages/render-cli/src/walking-contact.test.mjs
@@ -0,0 +1,127 @@
+import { afterAll, beforeAll, expect, it, vi } from "vitest";
+import { readFile, writeFile, mkdtemp, rm, mkdir } from "node:fs/promises";
+import { tmpdir } from "node:os";
+import path from "node:path";
+import { compile } from "@sa/episode-compiler";
+import {
+  CompiledEpisodeSchema,
+  createArticulatedPlayback,
+} from "@sa/episode-ir";
+import { materialize } from "@sa/episode-materializer";
+import { walkingContactSource } from "../../episode-materializer/tests/support/walking-contact-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "walking-contact-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "992-fixture-walking-contact.md");
+  await writeFile(filePath, walkingContactSource(source, silentWave()));
+  const result = await compile({ filePath, now: "2026-09-21T00:00:00Z" });
+  expect(result.diagnostics.filter((d) => d.level === "error")).toEqual([]);
+  const compiled = CompiledEpisodeSchema.parse(result.episode);
+  const speech = compiled.moments[2].articulated.speech;
+  const file = path.join(root, speech.audioFile);
+  await mkdir(path.dirname(file), { recursive: true });
+  await writeFile(file, silentWave());
+  vi.stubEnv("SA_MEDIA_ROOT", root);
+  episode = CompiledEpisodeSchema.parse(
+    (await materialize(compiled, { skipMusicBed: true })).episode,
+  );
+  expect(episode.moments.map((m) => m.articulated.performance)).toEqual(
+    compiled.moments.map((m) => m.articulated.performance),
+  );
+  records = [];
+  for (const m of episode.moments) {
+    const player = await createArticulatedPlayback(m.articulated, m, {
+      width: 1080,
+      height: 1080,
+      fps: 30,
+      experimentalArticulated: true,
+    });
+    for (
+      let frame = (m.startMs * 30) / 1000;
+      frame < (m.endMs * 30) / 1000;
+      frame++
+    )
+      records.push({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      });
+  }
+}, 30000);
+afterAll(async () => {
+  vi.unstubAllEnvs();
+  if (root) await rm(root, { recursive: true, force: true });
+});
+const assess = (r = records, e = episode) => measurePerformance(r, 30, e);
+const travel = (result) =>
+  result.find((g) => g.entity === "articulated:travel-01/performer");
+it("preserves five travel contacts and all existing arrival, attention and gesture contracts", () => {
+  const groups = assess();
+  const contracts = groups.flatMap((g) => g.contracts);
+  expect(contracts).toHaveLength(18);
+  expect(contracts.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(travel(groups).contracts).toHaveLength(5);
+  expect(travel(groups).rootDistancePixels).toBeCloseTo(160);
+  expect(
+    travel(groups).contracts.every((c) => c.maximumDistancePixels < 1e-9),
+  ).toBe(true);
+});
+it("declares support every displayed travel frame while the other foot swings", () => {
+  const contracts = episode.moments[0].articulated.performance;
+  for (let frame = 0; frame < 60; frame++)
+    expect(
+      contracts.some((c) => c.frames[0] <= frame && frame < c.frames[1]),
+    ).toBe(true);
+  const anchor = (frame, id) =>
+    records.find((r) => r.frame === frame).data.resolved.actors[0].anchors[id];
+  for (const [frame, id] of [
+    [7, "right-sole"],
+    [22, "left-sole"],
+    [37, "right-sole"],
+    [50, "left-sole"],
+  ])
+    expect(anchor(frame, id)[1]).toBeLessThan(anchor(0, id)[1] - 20);
+});
+it("fails moving-root stance when authored foot counter-motion is removed", async () => {
+  const changed = structuredClone(episode);
+  const moment = changed.moments[0];
+  for (const track of moment.articulated.production.actors[0].performances[0]
+    .tracks)
+    if (["travel-left-foot", "travel-right-foot"].includes(track.id))
+      for (const key of track.keys) key.value = [0, 0];
+  CompiledEpisodeSchema.parse(changed);
+  const player = await createArticulatedPlayback(moment.articulated, moment, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const translated = records.map((r) =>
+    r.entity === "articulated:travel-01"
+      ? { ...r, data: { resolved: player.sample(r.frame).resolvedFrame } }
+      : r,
+  );
+  const finding = travel(assess(translated, changed));
+  expect(finding.rootDistancePixels).toBeCloseTo(160);
+  expect(
+    finding.contracts.filter((c) => c.status === "fail").map((c) => c.id),
+  ).toEqual(["left-first-step", "right-first-step", "left-second-step"]);
+});
+it("keeps an incomplete contact interval unknown", () => {
+  const result = travel(assess(records.filter((r) => r.frame !== 22)));
+  expect(
+    result.contracts.find((c) => c.id === "right-first-step"),
+  ).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 22",
+  });
+});

```
