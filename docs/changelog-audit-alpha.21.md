# 更新日志对账附录：`1.0.0-alpha.21` 之后

本附录供开发与审阅，不随应用打包。面向用户的摘要见 [更新日志](changelog.md)。

- 基线：`3ec008250e1f09600d6659dd7989c0643017ff61`，上一次正式更新日志条目对应的提交（2026-12-07），不是从最近的本地标签推算。
- 对账上限：`6ed8656d35dc4ee1888011692933ac60ecd458aa`，本轮仅更新日志的提交之前的源码快照。
- 提交历史：225 个（其中合并提交 32 个、非合并提交 193 个；第一父链 71 个）。下表包含完整范围，而不只是第一父链。
- 快照净变更：464 条路径（新增 127、修改 337、删除 0、重命名 0）。路径表是首尾快照的差异，不是每个提交触及路径的并集；中途改了又恢复的文件不会出现在净变更表。
- 这不是新的版本编号、发布记录或验收结论。

## 复核方法

在 App 仓库根目录执行：

```sh
base=3ec008250e1f09600d6659dd7989c0643017ff61
source=6ed8656d35dc4ee1888011692933ac60ecd458aa
git merge-base --is-ancestor "$base" "$source"
git rev-list --count "$base..$source"
git rev-list --count --merges "$base..$source"
git rev-list --count --first-parent "$base..$source"
git log --topo-order --format='%H%x09%cs%x09%P' "$base..$source"
git diff --name-status --find-renames=50% -l0 "$base" "$source"
```

## 全量提交

日期为 Git 提交者日期，`合并` 表示该提交有多个父提交。

| 提交 | 日期 | 合并 |
| --- | --- | --- |
| `6ed8656d35dc4ee1888011692933ac60ecd458aa` | 2026-12-19 | 否 |
| `c77f7faf7d2e3cffc3f5c8ceffb33b406627bd62` | 2026-12-19 | 否 |
| `b53cfcbb206006c178064b612ca9253708cc34ca` | 2026-12-17 | 否 |
| `9d1af0829bc492509b74d909909b727b1e303c91` | 2026-12-17 | 否 |
| `394053f46bc66e1f0e07ca9802c10daf32b76737` | 2026-12-17 | 否 |
| `b736d42fb67ee06d3888d7362165fdec8f231c07` | 2026-12-17 | 否 |
| `7f26e0e856bb4d529b9006b1eb579d526c01aea4` | 2026-12-17 | 否 |
| `17c6d9be8e7c08aa0bce9309b62578f889c697a0` | 2026-12-17 | 否 |
| `070b3f29857a158252bd95359aa78ac14285bf72` | 2026-12-16 | 是 |
| `36e154ac4f1d15010d2b0f3e271a7dc2217e2ea4` | 2026-12-15 | 否 |
| `d15fed02356443764c2665ae60baf6f3e3138726` | 2026-12-15 | 否 |
| `2e169249558567d465379f217288b87d64e0308c` | 2026-12-15 | 否 |
| `23cdca6c474a4d1b634e7f677cb7db23c1c558b7` | 2026-12-15 | 否 |
| `3f20788a04565db0fd47e073badcdb7bbeaf9931` | 2026-12-15 | 否 |
| `6b698a9349c127bbe5bff64cc2ea6ffcf7bfae86` | 2026-12-15 | 否 |
| `db02592de9ab84926e0d528d16f21259b435dfed` | 2026-12-15 | 否 |
| `50ed1eb09b09154542086bd9fb97090ffd11eb72` | 2026-12-15 | 否 |
| `e4fd10fe233c8fa374311cc804762197f220d981` | 2026-12-15 | 否 |
| `0a4a8f90c01193725a72d90b34931d4f98735c01` | 2026-12-15 | 否 |
| `c9af19c79d87f99645a4729f880e8684ba82f1d2` | 2026-12-15 | 否 |
| `80451fcb1408d71e77e680c8b81cac7dbf8b67cb` | 2026-12-15 | 否 |
| `6ef5876b5242c2719839a5e220794f40adf7de95` | 2026-12-15 | 否 |
| `45c052381eb82120815fd5d05accc6ea2a491b80` | 2026-12-15 | 否 |
| `06d15c66e3a4aec55d9035265e166fa673119689` | 2026-12-15 | 否 |
| `2a712adf7e99d391bcd1eec99dc31583aea5840a` | 2026-12-16 | 否 |
| `5cf25ad3f635cc3642fa79a936a5dfc4e5b33bc6` | 2026-12-16 | 否 |
| `12762ec085eb11371170113579e3d6bdc39673ec` | 2026-12-16 | 否 |
| `bc1d2b19efea96e60ffe4612584e8a04d01edf53` | 2026-12-16 | 否 |
| `3d1919587703dc51d6bf93b93f61600157675028` | 2026-12-16 | 是 |
| `524b4170f05393e5dfd26a695380fabfa2111973` | 2026-12-16 | 否 |
| `242b8b3ddce27818d8159af0bbbc6cde2d7a8101` | 2026-12-16 | 否 |
| `95494f5fcaf3868af75fbcd83608184a7d8a9b9b` | 2026-12-16 | 否 |
| `ccd3d21190a2311908901267ac23cd26307ad147` | 2026-12-16 | 否 |
| `e42ee0d3f95e67fb256c487665d516db6eee4184` | 2026-12-16 | 否 |
| `4b6eeb96b54174c37543ae1e8bb7b306cddd7020` | 2026-12-16 | 否 |
| `733a1f208412dc8249915fd6d7239470bc13f503` | 2026-12-16 | 否 |
| `fd56597311603d46d8c2a385b40093dfa3ab5d98` | 2026-12-16 | 是 |
| `4e9badd31e190fae440a3cc9a860a4048dbd9ee1` | 2026-12-16 | 否 |
| `0036bb82afa62dd4530be224cbdb70163c21d231` | 2026-12-16 | 是 |
| `67ec4475e439d5544b42553c8f260afc689352ab` | 2026-12-16 | 否 |
| `fd78f73ba25cb5695a0ed154a37a6850ac19d570` | 2026-12-16 | 是 |
| `e8980b57e08ec3d38339a27dba7c55b06f11244d` | 2026-12-16 | 否 |
| `addfb2054da54c766867dceac820a886d44a4d1d` | 2026-12-16 | 是 |
| `ea719e97804cfa7d40ce090bb3fed587cf243ad0` | 2026-12-16 | 否 |
| `3ac1cb9f8887a9240fb43ba6b5bf66b0311d7a55` | 2026-12-16 | 是 |
| `0843a67d0be52d80926b00f4ba2c8ee4f5986efa` | 2026-12-16 | 否 |
| `e6f117d0ea03f82b3ce480afec23bf1c8a9a4fbf` | 2026-12-16 | 否 |
| `76aed155cffbb44681c055a622b50e14c95db6c8` | 2026-12-16 | 否 |
| `5ff73be97b39d080c30700fb93edbd3b6925586c` | 2026-12-15 | 是 |
| `6485b22921f5b9cef3a9acd71c3b7179335ff1ee` | 2026-12-15 | 否 |
| `8005add275101afca4324c5ab4ae0e5da039ea2f` | 2026-12-15 | 否 |
| `f51d34ced643d6d9931a20f897021b8a08760390` | 2026-12-15 | 是 |
| `124523eb83926fa5bd7cca25ded95b4591e5779e` | 2026-12-15 | 否 |
| `88b06af723ab8d71afccd77df557616c743c6e8e` | 2026-12-15 | 否 |
| `ebafe9b0ce9b4d3e83e4f2d731cfb41ac5133537` | 2026-12-15 | 是 |
| `7ce59978e17b5d2d6cbc332e0d119f8f9464a135` | 2026-12-15 | 否 |
| `c1ab105599b1d21f1f3a70590201f13f6b18e7a1` | 2026-12-15 | 是 |
| `48052db31824bf03a5bfbb881ea9cb113fdd5ccb` | 2026-12-15 | 否 |
| `fe3bdf5535621063f35b241ab8ac88dac68f9d7e` | 2026-12-15 | 否 |
| `e8abcd766c2d033898e169cee1176193239fa62b` | 2026-12-15 | 是 |
| `ca4a11837374539da57fb06af87af800c2c98a3f` | 2026-12-15 | 否 |
| `25bb98d70e21fccfa49a4bcc57aa552315336486` | 2026-12-15 | 否 |
| `7caa85af8b29602130b2832563cdfdebd5db6108` | 2026-12-15 | 否 |
| `b44ebe6c164e06789ce1cf4efff70959f7988379` | 2026-12-15 | 否 |
| `6c70ed3e76b1c61c80efd9f541b5e8fb4a33ba8a` | 2026-12-15 | 是 |
| `9c236a26fb3199e9cfd4b22f1e32d463326aa8b9` | 2026-12-15 | 否 |
| `aa4c97a5a6f53bc87db0c2f208f2af26ddefe55b` | 2026-12-15 | 是 |
| `71a3a0306edb0be57789b8b6c33e952b97d22910` | 2026-12-15 | 否 |
| `02a013faa4cd8fb77a602f07b764255f5298740f` | 2026-12-15 | 否 |
| `332e2e110ca5f3491a655dab64ccb6a8a2134470` | 2026-12-15 | 是 |
| `f6fb11bce7b217100b4b561d1818d0efbddf745c` | 2026-12-15 | 否 |
| `f89b609a5e01efd4852f59f9b39b900ec5a7c453` | 2026-12-15 | 否 |
| `cb97b694f5eb2afc37b87b273a25e9a4e71a9e49` | 2026-12-15 | 否 |
| `3c2631ed1162d9b60c1743f05eb63e4808e9d1bb` | 2026-12-15 | 是 |
| `104044e00d2a0a5ee0bf801c496c54576935f07f` | 2026-12-15 | 否 |
| `e5b936780e822f2388be642ea6a840238e40b246` | 2026-12-15 | 否 |
| `2245bc6a89c3bbfa2d031792ebd327fe0ad00332` | 2026-12-15 | 是 |
| `36242ff59c2ec01dbbd2a721fe6260aaaf55dec8` | 2026-12-15 | 否 |
| `f742f8b5318cd3aee97b8d79e2924428c047ffaa` | 2026-12-15 | 否 |
| `e0e09a94cf9849ee690cef87460c6e10d0da7dff` | 2026-12-15 | 是 |
| `3a1c9e04e0aa5deb532b25b3b4742288593c3f64` | 2026-12-15 | 否 |
| `04844534187a790a3a1bdb3f23a8915ad7890d4e` | 2026-12-15 | 否 |
| `044a26b144ddb499e6b2224893f30c193b3906b5` | 2026-12-15 | 否 |
| `46322aedbda0edd92ca191fabfb8539bafb6e969` | 2026-12-15 | 是 |
| `78f8411c26551bf25b529b334352b136aafbd14f` | 2026-12-15 | 否 |
| `44cf356af5cecc01949728752e3b51e971ba5635` | 2026-12-16 | 否 |
| `0e2f0b671a67fe008142b64c436250c64ad5342d` | 2026-12-15 | 否 |
| `4f2d460f538c3fc03cc03961fd889eaafd1cbd0c` | 2026-12-15 | 否 |
| `af17703e358d030c7a9aeee552ae705e2c0bdb4c` | 2026-12-15 | 否 |
| `376ac79a5733687a624703283377d5288cd0fe6d` | 2026-12-15 | 否 |
| `d65ca9d4d4d28c2392a3f8b2ee844beca10262c6` | 2026-12-15 | 否 |
| `14160884827f7cc54a32f51812a1177741973193` | 2026-12-15 | 否 |
| `aa99ba57d34ed939f76c98b9c89ba9730ae58ff1` | 2026-12-15 | 否 |
| `7e1890105a0e8d8caeae83c123ec6e306b05cf92` | 2026-12-15 | 否 |
| `6ec3a299ba6c08ea6c020803e5d89ccba3e6e2e2` | 2026-12-15 | 否 |
| `cc0875d26fd43c37551dd84fded306af96232b40` | 2026-12-15 | 否 |
| `9c0e3f0160c2695dc392baba8fa2cbf65b780652` | 2026-12-15 | 否 |
| `f9ef31b59aceae9d0bba2dd4ddb19f29c2c357d6` | 2026-12-15 | 否 |
| `afeeb327d77f3e2c3bcf8ac6d30dfe51c3595176` | 2026-12-14 | 否 |
| `69c927cf7d90137242d550330868601488ab01e9` | 2026-12-14 | 否 |
| `e363223b1dfb0768471d508327dc3b6319f57ab0` | 2026-12-14 | 否 |
| `0ac38a31f2f26989c5361dc55d63b2e3209f8f35` | 2026-12-14 | 否 |
| `b3e0f496b7e9b240a20ab7c05cf039d0738cb510` | 2026-12-13 | 否 |
| `2f2c70e0219f45822ac36477f9bd52de215782fd` | 2026-12-13 | 否 |
| `5a4c9fb74918b1ca258be3fbeb149b7304538634` | 2026-12-13 | 否 |
| `3b52b486f6b86aa7d993b48bf16dc1ec9d8d72ae` | 2026-12-13 | 否 |
| `d28ce0e1de828cab9e691c3209492cf953e94401` | 2026-12-13 | 否 |
| `1a59a3b763433ef05aee7560f6a8760178d63ecc` | 2026-12-13 | 否 |
| `cf65e33db9f2c49c95d9a4db3068fc8f3974e176` | 2026-12-13 | 否 |
| `5cb61d586f93132e9e9388318bc0ea0f106395b3` | 2026-12-13 | 否 |
| `fad5da1d4080ab5eb6e104725d0d2de4d12cc385` | 2026-12-13 | 否 |
| `5ad237edbaaa8feddb647eea5a0ec5fc822d2c7e` | 2026-12-13 | 否 |
| `814725a1c5ea6902976c2c6c4f500690ca2db6c3` | 2026-12-13 | 否 |
| `abff8f54588062603460488c617821365ea4545e` | 2026-12-13 | 否 |
| `b7eb28d4d0f40b8bec66f9aa8b73043b8b57e8d6` | 2026-12-13 | 否 |
| `5d891d51e6d820c6923410c0b2c81cf82df9762f` | 2026-12-13 | 否 |
| `44e99544d852f532c58aae6b4432beaedf0fecfd` | 2026-12-13 | 否 |
| `23eadfbdcfeb44c34dd8d8dd94bf63c826bc020b` | 2026-12-13 | 否 |
| `c38fe44fc33f542fde370fdec182a22166d11f58` | 2026-12-13 | 否 |
| `e01541c997d774c827cb39311a694b1eecfc6c65` | 2026-12-13 | 否 |
| `14a751f6778e803a3805123035b2c41620b235b2` | 2026-12-13 | 否 |
| `a527ed9c35d65ae8a5ff4bf3f4c41e8d7d7d2ae2` | 2026-12-13 | 否 |
| `b9837616ea45b47a4e0d07cf1a2f6e711577f731` | 2026-12-13 | 否 |
| `f4f59a3fc41c555e4d79d69eabc0967fbb571e4b` | 2026-12-13 | 否 |
| `6863dc7982b75eb18f3ddb10296eed2e4f6d034a` | 2026-12-13 | 否 |
| `604ce94d1c2c7b2fdfd5f80e956549c87c624ee2` | 2026-12-12 | 是 |
| `825820b839ce71746764072f7b83323aff18af46` | 2026-12-12 | 否 |
| `5be02720534cf969b652714cd3199c4bf5eba963` | 2026-12-12 | 否 |
| `77988516a3c201ea9236f0bda518420389e8c2bf` | 2026-12-12 | 否 |
| `9ca795e9e901fb072f5b0945377820cd576488c9` | 2026-12-12 | 否 |
| `162634d90b6d2afc2712e50e86c0ac8799745b98` | 2026-12-12 | 否 |
| `dcfae14b8e1b3888421ee53b3ba7c08bcc347bf7` | 2026-12-12 | 否 |
| `271ec6c867d36b1d88701f37a0a4a3616356756a` | 2026-12-12 | 否 |
| `1cd614ece9f5b80853c54461e0e03d9bc1f3f741` | 2026-12-12 | 否 |
| `f83e9f6b67a14004877ed8d6a1ed1cc729a64c3d` | 2026-12-12 | 是 |
| `8edc16200c9502f207c4800fb312a9e030e3b795` | 2026-12-12 | 否 |
| `e991393b208f1c1b220c0e85240bb235d69627ba` | 2026-12-12 | 否 |
| `8cb9918a554b0c20e7b09cc29def7f299087ed49` | 2026-12-11 | 否 |
| `5ab02f8d793c5bef2c338917d87ffff0e1a23424` | 2026-12-11 | 否 |
| `06f5296ff518c2e63907fded5da91e431738fad2` | 2026-12-11 | 否 |
| `ac8fb67f19b26ff409147e466b954b75607da9fb` | 2026-12-11 | 是 |
| `707cb3954216c86df7c67e66e32ce98da39250c5` | 2026-12-11 | 否 |
| `c2359755f0e5941b08229720d333a00077b6751c` | 2026-12-11 | 否 |
| `86e928224be45b4c4c99b6752ebdbe1e1ca3bbd3` | 2026-12-11 | 否 |
| `57abb7dd48d22e9a7623bf8efccd936fb7332d36` | 2026-12-11 | 否 |
| `58154db5823fd7bdca797b28f953321d7d233ac0` | 2026-12-10 | 是 |
| `c5ab5d094904ccd3e3949dc15e07c54bb2d177dd` | 2026-12-10 | 否 |
| `124c60454e146237780d29ac39740d745fbce801` | 2026-12-10 | 否 |
| `eb8e0701cd948eb6ac64b6c97aa9a005ae5dc6c6` | 2026-12-09 | 否 |
| `e0b8ad0bcc804783be30f060418a8b2c115bca26` | 2026-12-09 | 否 |
| `a469b56f882a32a660b5b4cf95f58646566691ab` | 2026-12-09 | 是 |
| `2f918f305495d19971d147a995b2481c437475fa` | 2026-12-09 | 否 |
| `7e927a9f6c6656ab41e3e6a76aaa8c7e7ca78427` | 2026-12-09 | 否 |
| `eec52b48659f5982f205b21be02d1d87d281a1de` | 2026-12-09 | 是 |
| `d2baf105d0954599154c5c95e5097f801c9edcea` | 2026-12-09 | 是 |
| `6184d837a1ce693f442b8bf4088f945c3e5a1218` | 2026-12-09 | 是 |
| `8e14c2bb0e666bcb5560c3e67f9a86ccfc9d2475` | 2026-12-08 | 否 |
| `bd3b6c408156fa0d4fdadb24034d6f5159061daa` | 2026-12-08 | 否 |
| `43e60fed250eb3ecd0d4a33d545ae26ed6cdaf60` | 2026-12-08 | 否 |
| `2aca828885ea79a272044f10206b42dd22149390` | 2026-12-08 | 否 |
| `1c49ce6da2a989dcb66413f0aced326399475d7c` | 2026-12-08 | 否 |
| `524f9d4e19f0beb072b8ec28440ccad206b86be6` | 2026-12-08 | 否 |
| `14a00429765cf1f15cb854900358dfa4091d280e` | 2026-12-08 | 否 |
| `8dd494d47c239b00f1f4e02fb79c959619e0c972` | 2026-12-08 | 否 |
| `377150d0ab39640dfa25e8b32878e07d9f1c5f08` | 2026-12-08 | 否 |
| `eb9435b6a812450c19cd3234e530f269f25820d0` | 2026-12-08 | 否 |
| `275a18a23a2527ed1b66bc504f6516792b4460dd` | 2026-12-08 | 否 |
| `70810e4bf386684ab01afbfd42c2e39003c3a1d0` | 2026-12-08 | 否 |
| `ab2f83831eb3c6177bf8ec8a260dcd55fea20dcc` | 2026-12-09 | 是 |
| `72f81772a4e03193f4bb0bf2b2f6ec0195dbc30e` | 2026-12-09 | 是 |
| `df440b887bb9b1e403489cbb1d6dae6ed2ca4ff7` | 2026-12-09 | 否 |
| `315d7042d77a945b287382593b605b595fb7e5cc` | 2026-12-09 | 否 |
| `ecc8ab6af32108c4c6d82dea0456f28f75891596` | 2026-12-09 | 否 |
| `ea2ff849dace215ab44ec084ae91e33e2094ca5f` | 2026-12-09 | 否 |
| `9056c48d03d1ef98997e5b30f6c44f3b3802e253` | 2026-12-09 | 否 |
| `d3a3b6b370d459ab85b4826d93f2a804377c9ce9` | 2026-12-09 | 否 |
| `1e9af52d8fae246696f3aeb34bc31aa336b0b767` | 2026-12-09 | 否 |
| `28379914d1ebfe710590a2c27664c016d05c750c` | 2026-12-09 | 否 |
| `86a2aaf4191f20194172820d18fd32f92b1ba8cc` | 2026-12-09 | 否 |
| `93b2f53d91fc38fb690caf8a07d1b715d8f93b7d` | 2026-12-09 | 否 |
| `c57af1dc52df0446c57281aa38f3cf585d2e2c23` | 2026-12-09 | 否 |
| `ed40f71b41cf998463b3d2503211ba93a3a15711` | 2026-12-09 | 否 |
| `626df609e26f482d32b90915b10c1d6be85f673d` | 2026-12-09 | 否 |
| `b54cf54293257d4742524b4b5e39f414108517a4` | 2026-12-09 | 否 |
| `4afc50d735d7ea4c73317625f27b832db8121f1c` | 2026-12-09 | 否 |
| `5e5a3d843fea0b9d8e7d55ab66c93c09d6afe19f` | 2026-12-09 | 否 |
| `181259b06254df2732ade7ca9cc8ad91d43e45ca` | 2026-12-09 | 否 |
| `b8def07d2d29378d10fc99e93f9d33ed832bd5d2` | 2026-12-09 | 否 |
| `3c4e5e438a4498ffe74443a4668ee9d7ec421669` | 2026-12-09 | 否 |
| `acf062d032c920c7377ed0ff94e3fd4dfe68b657` | 2026-12-09 | 否 |
| `9a955a40a09de2fd101886afcf0cbe899b81c359` | 2026-12-09 | 否 |
| `3a79e33dbaddd3430c639a03071cb9dcd6ee4eac` | 2026-12-09 | 否 |
| `4d9ab2b3b38702045dabad02f5697df2fd160084` | 2026-12-09 | 否 |
| `8b9eb12d58ffcd296c8e209bd34baf32b660eae3` | 2026-12-09 | 否 |
| `a5028f93248f8e6a72bbb54a34c52bc74ca9d7bc` | 2026-12-09 | 否 |
| `97168fad188aca6d10efde7e662b639ac6be1e89` | 2026-12-09 | 否 |
| `c60bd65c45f39c8ea4c4be89078bfed41e95b6b1` | 2026-12-09 | 否 |
| `e008290b8ab465aadb5d68ad5ca5eb516de9003c` | 2026-12-09 | 否 |
| `266e7db23e6e303c005e39b3a925ee778ed5a22c` | 2026-12-09 | 否 |
| `f6f59fa3d9864bfd6ae138dbadd622969ea2d8ac` | 2026-12-09 | 否 |
| `c7ecd4a6610ce7addc454aa75a41dfb8aab83195` | 2026-12-09 | 否 |
| `b3089cf9c59418a7fbbc43ad8af4c3bd843c0ebe` | 2026-12-09 | 否 |
| `5279d834a51d298e0b974f1098e5d533c00ccd2a` | 2026-12-09 | 否 |
| `7fedf5dcd82c6fa3179530903b15facd62aa70a5` | 2026-12-09 | 否 |
| `61e452d73e35c137a6f366ac98ab9b999db86a8a` | 2026-12-09 | 是 |
| `603f67d81f63c0f5fe16146c9bf6b0b832bc3dbe` | 2026-12-09 | 是 |
| `0fc7c22240ce73449214576c4773fb588c852b51` | 2026-12-08 | 否 |
| `e830fa4609c99fca252d8a4e03f77449abea1788` | 2026-12-08 | 否 |
| `500ad2c73c009aca17d0afdb209eaa96f76f81e3` | 2026-12-08 | 否 |
| `24bb4d153c7454dc51d4d039373a7deddb0ee61d` | 2026-12-08 | 否 |
| `1e8f76b53149809a2dc2b0bc600f101725799b1d` | 2026-12-08 | 否 |
| `56cb8556eaf605fecd8a382c09f73fa7dbae96e4` | 2026-12-08 | 否 |
| `d9820ddc117bea90d1d51c242911788c0e588014` | 2026-12-08 | 否 |
| `fc53c936bbe0b5cebd4f9178614945e0109fe81c` | 2026-12-08 | 否 |
| `d31f8ba563b0abafdcf9687ffcc93b7362282cda` | 2026-12-08 | 否 |
| `fa25e65520a32df64d9437c11539fb0d43dc5276` | 2026-12-08 | 否 |
| `f1a61f9f53f859d514372365a72758c9a5fd803c` | 2026-12-08 | 否 |
| `4cf89c12d71613124ec4511591a12b99e0283452` | 2026-12-08 | 否 |
| `8ba94a42ea7d2b707fece349959c5bb45de852de` | 2026-12-08 | 否 |
| `b1372fc5fb4b883f0e07a5a7352688eb0c4516f7` | 2026-12-08 | 否 |
| `cdb8f4140348f58c8ca1f6d72bf1ad4edb2d4955` | 2026-12-08 | 否 |
| `fcbde7e506ae1b570b0239fd3159b9f9fdb5217a` | 2026-12-08 | 是 |
| `685dd2b7938da813c32cec3b093207b819e73a23` | 2026-12-07 | 否 |
| `2a09416d76e27dbb0d68283fdc003eddae1bc634` | 2026-12-07 | 否 |
| `6b813efd69596b98e4de9e07b07029d35061fdbd` | 2026-12-07 | 否 |

## 文件净变更

`A` 新增，`M` 修改，`D` 删除，`R` 重命名。

| 状态 | 路径 |
| --- | --- |
| `M` | `.gitcode/workflows/quality.yml` |
| `M` | `.github/scripts/ci_gen_env.sh` |
| `M` | `.github/workflows/ci.yml` |
| `M` | `.github/workflows/quality.yml` |
| `M` | `.github/workflows/security-scan.yml` |
| `M` | `CLAUDE.md` |
| `A` | `android/app/src/main/res/drawable/ic_imboy_notification.xml` |
| `A` | `android/app/src/main/res/raw/imboy_notification_keep.xml` |
| `M` | `android/build.gradle.kts` |
| `M` | `assets/i18n/ar-SA/channel.i18n.yaml` |
| `A` | `assets/i18n/ar-SA/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/ar-SA/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/de-DE/channel.i18n.yaml` |
| `A` | `assets/i18n/de-DE/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/de-DE/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/en-US/account.i18n.yaml` |
| `M` | `assets/i18n/en-US/channel.i18n.yaml` |
| `M` | `assets/i18n/en-US/common.i18n.yaml` |
| `A` | `assets/i18n/en-US/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/en-US/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/fr-FR/channel.i18n.yaml` |
| `A` | `assets/i18n/fr-FR/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/fr-FR/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/it-IT/channel.i18n.yaml` |
| `A` | `assets/i18n/it-IT/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/it-IT/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/ja-JP/channel.i18n.yaml` |
| `A` | `assets/i18n/ja-JP/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/ja-JP/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/ko-KR/channel.i18n.yaml` |
| `A` | `assets/i18n/ko-KR/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/ko-KR/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/ru-RU/channel.i18n.yaml` |
| `A` | `assets/i18n/ru-RU/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/ru-RU/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/zh-CN/account.i18n.yaml` |
| `M` | `assets/i18n/zh-CN/channel.i18n.yaml` |
| `M` | `assets/i18n/zh-CN/common.i18n.yaml` |
| `A` | `assets/i18n/zh-CN/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/zh-CN/enterpriseApp.i18n.yaml` |
| `M` | `assets/i18n/zh-Hant/channel.i18n.yaml` |
| `A` | `assets/i18n/zh-Hant/enterpriseAnnouncements.i18n.yaml` |
| `M` | `assets/i18n/zh-Hant/enterpriseApp.i18n.yaml` |
| `M` | `assets/migrations/downgrade.sql` |
| `M` | `assets/migrations/upgrade.sql` |
| `M` | `docs/README.md` |
| `M` | `docs/prompts/ECC_USE_CASES.zh-CN.md` |
| `A` | `docs/retro/group-collab/backend-fix-plan.md` |
| `A` | `docs/retro/group-collab/gap-register.md` |
| `A` | `integration_test/customer_service/pg30_cs_wal_native_test.dart` |
| `M` | `integration_test/enterprise/enterprise_scope_native_business_checks.dart` |
| `M` | `integration_test/enterprise/enterprise_scope_native_test.dart` |
| `M` | `integration_test/enterprise/macos_storage_isolation.dart` |
| `M` | `integration_test/enterprise/oa_login_real_backend_test.dart` |
| `M` | `integration_test/rtc/c2c_call_matrix_a_side_test.dart` |
| `M` | `integration_test/rtc/c2c_call_matrix_b_side_test.dart` |
| `A` | `integration_test/rtc/pg30_bound_observer.dart` |
| `A` | `integration_test/rtc/pg30_c2c_mutation_native_test.dart` |
| `A` | `integration_test/rtc/pg30_c2c_replay_native_test.dart` |
| `A` | `integration_test/rtc/pg30_c2g_batch_read_native_test.dart` |
| `A` | `integration_test/rtc/pg30_channel_add_update_native_test.dart` |
| `A` | `integration_test/rtc/pg30_channel_delete_native_test.dart` |
| `A` | `integration_test/rtc/pg30_channel_publication_native_test.dart` |
| `A` | `integration_test/rtc/pg30_channel_role_native_test.dart` |
| `A` | `integration_test/rtc/pg30_friend_wal_native_test.dart` |
| `A` | `integration_test/rtc/pg30_group_dissolve_native_test.dart` |
| `A` | `integration_test/rtc/pg30_group_notice_native_test.dart` |
| `A` | `integration_test/rtc/pg30_group_role_native_test.dart` |
| `A` | `integration_test/rtc/pg30_moment_comment_native_test.dart` |
| `A` | `integration_test/rtc/pg30_moment_feed_native_test.dart` |
| `A` | `integration_test/rtc/pg30_moment_mention_native_test.dart` |
| `A` | `integration_test/rtc/pg30_rtc_history_restore_test.dart` |
| `A` | `integration_test/rtc/pg30_rtc_history_scope.dart` |
| `A` | `integration_test/rtc/pg30_schedule_notification_native_test.dart` |
| `A` | `integration_test/rtc/pg30_transfer_native_test.dart` |
| `M` | `integration_test/rtc/rtc_e2e_helpers.dart` |
| `M` | `integration_test/rtc/rtc_negative_matrix_test.dart` |
| `M` | `integration_test/rtc/rtc_relay_realdevice_test.dart` |
| `M` | `ios/Podfile.lock` |
| `M` | `lib/app_core/feature_flags/app_manifest_service.dart` |
| `A` | `lib/app_core/feature_flags/journal_c2g_action_contract.dart` |
| `M` | `lib/component/chat/composer_emoji_panel.dart` |
| `M` | `lib/component/chat/enterprise_card_payload.dart` |
| `M` | `lib/component/chat/mention_model.dart` |
| `M` | `lib/component/chat/message.dart` |
| `M` | `lib/component/chat/message_audio_builder_support.dart` |
| `M` | `lib/component/chat/message_group_schedule_builder.dart` |
| `M` | `lib/component/extension/imboy_cache_manager.dart` |
| `A` | `lib/component/helper/browser_image_save.dart` |
| `A` | `lib/component/helper/browser_image_save_stub.dart` |
| `A` | `lib/component/helper/browser_image_save_web.dart` |
| `M` | `lib/component/helper/repaint_boundary.dart` |
| `M` | `lib/component/http/channel_id_response_decoder.dart` |
| `M` | `lib/component/http/http_parse.dart` |
| `M` | `lib/component/http/http_request_policy.dart` |
| `M` | `lib/component/image_gallery/image_gallery.dart` |
| `M` | `lib/component/upload/business_attachment_recovery_button.dart` |
| `M` | `lib/component/upload/resumable_business_recovery.dart` |
| `M` | `lib/config/init_group_self_heal.dart` |
| `M` | `lib/config/router/app_router.dart` |
| `M` | `lib/config/router/generated_product_feature_routes.dart` |
| `M` | `lib/config/router/routes/mine_routes.dart` |
| `M` | `lib/i18n/strings.g.dart` |
| `M` | `lib/i18n/strings_ar_SA.g.dart` |
| `M` | `lib/i18n/strings_de_DE.g.dart` |
| `M` | `lib/i18n/strings_en_US.g.dart` |
| `M` | `lib/i18n/strings_fr_FR.g.dart` |
| `M` | `lib/i18n/strings_it_IT.g.dart` |
| `M` | `lib/i18n/strings_ja_JP.g.dart` |
| `M` | `lib/i18n/strings_ko_KR.g.dart` |
| `M` | `lib/i18n/strings_ru_RU.g.dart` |
| `M` | `lib/i18n/strings_zh_CN.g.dart` |
| `M` | `lib/i18n/strings_zh_Hant.g.dart` |
| `M` | `lib/modules/customer_service/domain/cs_session_assets.dart` |
| `M` | `lib/modules/customer_service/domain/cs_session_events.dart` |
| `M` | `lib/modules/customer_service/domain/cs_session_flow.dart` |
| `A` | `lib/modules/customer_service/domain/cs_session_wal.dart` |
| `M` | `lib/modules/customer_service/infrastructure/cs_api.dart` |
| `M` | `lib/modules/customer_service/infrastructure/cs_asset_upload_operation.dart` |
| `M` | `lib/modules/customer_service/infrastructure/cs_seat_events_stream.dart` |
| `A` | `lib/modules/customer_service/infrastructure/cs_wal_cache.dart` |
| `A` | `lib/modules/customer_service/infrastructure/cs_wal_history.dart` |
| `M` | `lib/modules/customer_service/presentation/cs_session_page.dart` |
| `M` | `lib/modules/customer_service/presentation/cs_workspace_routes.dart` |
| `A` | `lib/modules/enterprise_announcements/announcement_native_reminders.dart` |
| `A` | `lib/modules/enterprise_announcements/enterprise_announcement_api.dart` |
| `A` | `lib/modules/enterprise_announcements/enterprise_announcements_page.dart` |
| `M` | `lib/modules/enterprise_app/domain/enterprise_app_error.dart` |
| `M` | `lib/modules/enterprise_app/infrastructure/enterprise_app_api.dart` |
| `M` | `lib/modules/group_collab/domain/group.dart` |
| `M` | `lib/modules/messaging/infrastructure/message_model_mapper.dart` |
| `M` | `lib/modules/messaging/infrastructure/message_repository.dart` |
| `M` | `lib/modules/moment_social/public.dart` |
| `A` | `lib/modules/organization/domain/organization_direct_conversation.dart` |
| `A` | `lib/modules/organization/domain/organization_direct_message_item.dart` |
| `A` | `lib/modules/organization/domain/organization_direct_read_state.dart` |
| `M` | `lib/modules/organization/domain/organization_models.dart` |
| `M` | `lib/modules/organization/infrastructure/organization_api.dart` |
| `A` | `lib/modules/organization/infrastructure/organization_direct_conversation_api.dart` |
| `A` | `lib/modules/organization/infrastructure/organization_direct_conversation_cache.dart` |
| `A` | `lib/modules/organization/infrastructure/organization_direct_message_service.dart` |
| `A` | `lib/modules/organization/presentation/organization_direct_composer.dart` |
| `A` | `lib/modules/organization/presentation/organization_direct_conversation_page.dart` |
| `A` | `lib/modules/organization/presentation/organization_direct_conversation_provider.dart` |
| `A` | `lib/modules/organization/presentation/organization_direct_message_bubble.dart` |
| `M` | `lib/modules/organization/presentation/organization_manage_page.dart` |
| `M` | `lib/modules/organization/presentation/organization_member_detail_page.dart` |
| `M` | `lib/modules/organization/presentation/organization_picker_page.dart` |
| `M` | `lib/modules/organization/presentation/organization_routes.dart` |
| `M` | `lib/modules/organization/presentation/organization_tools_page.dart` |
| `M` | `lib/page/channel/channel_article_page.dart` |
| `M` | `lib/page/channel/channel_detail_page.dart` |
| `M` | `lib/page/channel/channel_detail_provider.dart` |
| `M` | `lib/page/channel/channel_invitation_page.dart` |
| `M` | `lib/page/channel/channel_link_page.dart` |
| `M` | `lib/page/channel/channel_message_item.dart` |
| `M` | `lib/page/channel/channel_order_detail_page.dart` |
| `M` | `lib/page/channel/channel_provider.g.dart` |
| `M` | `lib/page/channel/paid/channel_paywall_view.dart` |
| `M` | `lib/page/channel/widgets/channel_publish_bar.dart` |
| `M` | `lib/page/chat/chat/attachment_handler.dart` |
| `M` | `lib/page/chat/chat/chat_message_item.dart` |
| `M` | `lib/page/chat/chat/chat_provider.dart` |
| `M` | `lib/page/chat/chat/chat_provider.g.dart` |
| `M` | `lib/page/chat/chat/chat_ui_media_builders.dart` |
| `M` | `lib/page/chat/chat/legacy_upload_recovery.dart` |
| `M` | `lib/page/chat/chat/services/chat_network_service.dart` |
| `M` | `lib/page/chat/p2p_call_screen/p2p_call_screen_page.dart` |
| `M` | `lib/page/chat/p2p_call_screen/p2p_call_screen_provider.dart` |
| `M` | `lib/page/chat/p2p_call_screen/p2p_call_screen_provider.g.dart` |
| `A` | `lib/page/chat/p2p_call_screen/p2p_media_access.dart` |
| `M` | `lib/page/chat/widget/chat_input.dart` |
| `M` | `lib/page/contact/new_friend/new_friend_provider.dart` |
| `M` | `lib/page/conversation/conversation_image_preview.dart` |
| `M` | `lib/page/conversation/conversation_projection.dart` |
| `M` | `lib/page/conversation/conversation_provider.g.dart` |
| `M` | `lib/page/group/announcement/group_announcement_provider.dart` |
| `M` | `lib/page/group/announcement/group_announcement_provider.g.dart` |
| `M` | `lib/page/group/group_detail/add_member_page.dart` |
| `M` | `lib/page/group/group_detail/add_member_provider.dart` |
| `M` | `lib/page/group/group_detail/group_detail_page.dart` |
| `M` | `lib/page/group/group_detail/group_detail_service.dart` |
| `M` | `lib/page/group/group_detail/widgets/group_info_card.dart` |
| `M` | `lib/page/group/group_list/group_list_service.dart` |
| `M` | `lib/page/group/group_member/group_member_page.dart` |
| `M` | `lib/page/group/group_role_rules.dart` |
| `M` | `lib/page/group/launch_chat/launch_chat_page.dart` |
| `M` | `lib/page/group/launch_chat/launch_chat_provider.dart` |
| `M` | `lib/page/group/launch_chat/launch_chat_provider.g.dart` |
| `M` | `lib/page/group/schedule/group_schedule_page.dart` |
| `M` | `lib/page/group/task/group_task_page.dart` |
| `M` | `lib/page/group/vote/group_vote_page.dart` |
| `M` | `lib/page/mine/feedback/feedback_detail_page.dart` |
| `M` | `lib/page/mine/feedback/feedback_provider.dart` |
| `M` | `lib/page/mine/feedback/feedback_provider.g.dart` |
| `M` | `lib/page/mine/storage_space/storage_space_page.dart` |
| `A` | `lib/page/mine/storage_space/storage_space_platform.dart` |
| `A` | `lib/page/mine/storage_space/storage_space_platform_native.dart` |
| `A` | `lib/page/mine/storage_space/storage_space_platform_web.dart` |
| `M` | `lib/page/mine/storage_space/storage_space_provider.dart` |
| `M` | `lib/page/mine/storage_space/storage_space_provider.g.dart` |
| `A` | `lib/page/mine/storage_space/storage_space_snapshot.dart` |
| `M` | `lib/page/mine/user_device/user_device_page.dart` |
| `M` | `lib/page/mine/user_device/user_device_provider.dart` |
| `M` | `lib/page/mine/user_device/user_device_provider.g.dart` |
| `M` | `lib/page/moment/moment_detail_page.dart` |
| `M` | `lib/page/moment/moment_feed_page.dart` |
| `M` | `lib/page/moment/moment_notify/moment_notify_page.dart` |
| `A` | `lib/page/passport/enterprise_notice_host.dart` |
| `M` | `lib/page/passport/login_page.dart` |
| `M` | `lib/page/passport/passport_notifier.dart` |
| `M` | `lib/page/passport/web_login_page.dart` |
| `M` | `lib/page/personal_info/profile/profile_provider.g.dart` |
| `M` | `lib/page/scanner/scanner_page.dart` |
| `M` | `lib/page/workspace/workspace_conversations_page.dart` |
| `M` | `lib/page/workspace/workspace_create_page.dart` |
| `A` | `lib/page/workspace/workspace_enterprise_member_picker.dart` |
| `M` | `lib/page/workspace/workspace_group_create_page.dart` |
| `M` | `lib/page/workspace/workspace_groups_page.dart` |
| `M` | `lib/page/workspace/workspace_overview_page.dart` |
| `M` | `lib/page/workspace/workspace_picker_page.dart` |
| `M` | `lib/page/workspace_shell/enterprise_shell_page.dart` |
| `A` | `lib/page/workspace_shell/single_workspace_display.dart` |
| `M` | `lib/page/workspace_shell/workspace_account_menu.dart` |
| `M` | `lib/page/workspace_shell/workspace_message_filter.dart` |
| `M` | `lib/run.dart` |
| `M` | `lib/service/account_local_data_service.dart` |
| `A` | `lib/service/browser_notification_stub.dart` |
| `A` | `lib/service/browser_notification_web.dart` |
| `M` | `lib/service/channel_service.dart` |
| `M` | `lib/service/creation_receipt/creation_intent_store.dart` |
| `M` | `lib/service/creation_receipt/creation_receipt_flow.dart` |
| `M` | `lib/service/creation_receipt/group_creation_receipt_service.dart` |
| `M` | `lib/service/e2ee/attachment_open_registry.dart` |
| `M` | `lib/service/e2ee/attachment_opener.dart` |
| `M` | `lib/service/e2ee/e2ee_outbound_router.dart` |
| `M` | `lib/service/e2ee/e2ee_protocol.dart` |
| `M` | `lib/service/e2ee/olm_protocol.dart` |
| `M` | `lib/service/e2ee_service.dart` |
| `A` | `lib/service/enterprise_notice_inbox.dart` |
| `M` | `lib/service/group_edit_s2c.dart` |
| `M` | `lib/service/group_notice_s2c.dart` |
| `A` | `lib/service/group_peer_leave.dart` |
| `M` | `lib/service/group_schedule_service.dart` |
| `M` | `lib/service/group_session_service.dart` |
| `M` | `lib/service/group_vote_service.dart` |
| `M` | `lib/service/jpush_flutter_binding.dart` |
| `M` | `lib/service/message.dart` |
| `M` | `lib/service/message_actions.dart` |
| `M` | `lib/service/message_actions_edit.dart` |
| `M` | `lib/service/message_actions_revoke_recovery.dart` |
| `M` | `lib/service/message_offline.dart` |
| `M` | `lib/service/message_offline_processing.dart` |
| `M` | `lib/service/message_persistence.dart` |
| `M` | `lib/service/message_read_receipts.dart` |
| `M` | `lib/service/message_read_sync_plan.dart` |
| `M` | `lib/service/message_retry.dart` |
| `M` | `lib/service/message_s2c.dart` |
| `M` | `lib/service/message_s2c_channel_handlers.dart` |
| `M` | `lib/service/message_type_constants.dart` |
| `A` | `lib/service/migrations/channel_message_removal_v45.dart` |
| `M` | `lib/service/migrations/manifest_all.dart` |
| `A` | `lib/service/migrations/role_revision_v44.dart` |
| `A` | `lib/service/migrations/upgrade_edges_v43.dart` |
| `A` | `lib/service/moment_feed_refresh.dart` |
| `M` | `lib/service/notification.dart` |
| `M` | `lib/service/notification_payload_rules.dart` |
| `M` | `lib/service/olm_session_decrypt.dart` |
| `M` | `lib/service/olm_session_service.dart` |
| `M` | `lib/service/pending_chat_actions.dart` |
| `M` | `lib/service/protocol/outbound_message.dart` |
| `M` | `lib/service/push_notification_service.dart` |
| `A` | `lib/service/s2c_user_presence.dart` |
| `A` | `lib/service/schedule_invalidate_s2c.dart` |
| `M` | `lib/service/schema_contract.dart` |
| `M` | `lib/service/sqlite.dart` |
| `M` | `lib/service/storage.dart` |
| `M` | `lib/service/websocket.dart` |
| `M` | `lib/service/ws_ack_forward_policy.dart` |
| `M` | `lib/store/api/feedback_api.dart` |
| `M` | `lib/store/api/group_api.dart` |
| `M` | `lib/store/api/group_member_api.dart` |
| `M` | `lib/store/api/group_schedule_api.dart` |
| `M` | `lib/store/api/moment_api.dart` |
| `M` | `lib/store/api/rtc_room_api.dart` |
| `M` | `lib/store/model/channel_message_model.dart` |
| `M` | `lib/store/model/feedback_model.dart` |
| `M` | `lib/store/model/message_model.dart` |
| `M` | `lib/store/repository/channel_message_repo_sqlite.dart` |
| `M` | `lib/store/repository/channel_repo_sqlite.dart` |
| `M` | `lib/store/repository/conversation_repo_sqlite.dart` |
| `A` | `lib/store/repository/group_journal_tenure.dart` |
| `M` | `lib/store/repository/group_list_session_persistence.dart` |
| `M` | `lib/store/repository/group_member_repo_sqlite.dart` |
| `M` | `lib/store/repository/group_repo_sqlite.dart` |
| `M` | `lib/store/repository/local_message_hide.dart` |
| `M` | `lib/store/repository/message_query_reader.dart` |
| `M` | `lib/store/repository/message_repo_sqlite.dart` |
| `M` | `lib/store/repository/moment_notify_repo_sqlite.dart` |
| `M` | `lib/store/repository/offline_group_edits.dart` |
| `M` | `lib/store/repository/offline_message_writer.dart` |
| `M` | `lib/store/repository/user_repo_local.dart` |
| `M` | `macos/Podfile.lock` |
| `M` | `pubspec.lock` |
| `M` | `pubspec.yaml` |
| `M` | `scripts/check_flyer_chat_hosted.py` |
| `M` | `scripts/ci/impact_analysis.py` |
| `M` | `scripts/oa_native_sso_gate.py` |
| `M` | `scripts/quality/README.md` |
| `M` | `scripts/quality/check_file_size_ratchet.sh` |
| `A` | `scripts/quality/check_governance_assurance.py` |
| `M` | `scripts/quality/file_size_baseline.txt` |
| `M` | `scripts/verify_web_shell.sh` |
| `M` | `test/auto_test/catalog.json` |
| `M` | `test/auto_test/execution_contract.json` |
| `M` | `test/ci/test_impact_analysis.py` |
| `M` | `test/customer_service/cs_conversation_history_test.dart` |
| `A` | `test/customer_service/cs_native_wal_history_test.dart` |
| `M` | `test/customer_service/cs_seat_events_stream_test.dart` |
| `M` | `test/customer_service/cs_session_attachment_page_test.dart` |
| `A` | `test/enterprise_app/announcement_channel_link_test.dart` |
| `M` | `test/enterprise_app/enterprise_app_api_test.dart` |
| `M` | `test/enterprise_app/enterprise_directory_test.dart` |
| `M` | `test/enterprise_app/enterprise_group_admin_test.dart` |
| `M` | `test/enterprise_app/enterprise_message_origin_test.dart` |
| `M` | `test/fixtures/sqlite_migration/migration_inventory.dart` |
| `A` | `test/fixtures/sqlite_migration/schema/v43.json` |
| `A` | `test/fixtures/sqlite_migration/schema/v44.json` |
| `A` | `test/fixtures/sqlite_migration/schema/v45.json` |
| `M` | `test/organization/organization_api_contract_test.dart` |
| `M` | `test/organization/organization_api_session_generation_test.dart` |
| `A` | `test/organization/organization_direct_conversation_page_widget_test.dart` |
| `A` | `test/organization/organization_direct_conversation_test.dart` |
| `A` | `test/organization/organization_direct_e2ee_binding_test.dart` |
| `A` | `test/scripts/file_size_ratchet_test.sh` |
| `A` | `test/service/group_dissolve_chrome_test.dart` |
| `M` | `test/service/group_offline_revoke_http_test.dart` |
| `M` | `test/service/web_personal_history_chrome_support.dart` |
| `M` | `test/talk_record/error_mapping_test.dart` |
| `A` | `test/tooling/test_ci_gen_env_riverpod.py` |
| `M` | `test/tooling/test_ci_retry_build_downloads.py` |
| `M` | `test/tooling/test_cocoapods_source_policy.py` |
| `A` | `test/tooling/test_governance_assurance.py` |
| `M` | `test/unit_test/api/legacy_upload_recovery_widget_test.dart` |
| `M` | `test/unit_test/api_semantics/group_workspace_create_semantics_test.dart` |
| `A` | `test/unit_test/app_core/feature_flags/journal_c2g_action_contract_test.dart` |
| `A` | `test/unit_test/component/chat/enterprise_card_payload_test.dart` |
| `M` | `test/unit_test/component/chat/mention_model_test.dart` |
| `M` | `test/unit_test/component/http/channel_id_response_decoder_test.dart` |
| `M` | `test/unit_test/component/http/http_parse_test.dart` |
| `M` | `test/unit_test/component/http/http_request_policy_privacy_test.dart` |
| `M` | `test/unit_test/component/ui/chat_image_authorization_recovery_test.dart` |
| `M` | `test/unit_test/component/ui/flutter_ui_context_test.dart` |
| `M` | `test/unit_test/config/init_group_self_heal_test.dart` |
| `M` | `test/unit_test/integration/offline_cursor_recovery_support.dart` |
| `A` | `test/unit_test/modules/enterprise_announcements/announcement_native_reminders_test.dart` |
| `A` | `test/unit_test/modules/enterprise_announcements/enterprise_announcements_test.dart` |
| `M` | `test/unit_test/modules/messaging/message_model_mapper_history_bundle_test.dart` |
| `M` | `test/unit_test/modules/ops_governance/ops_governance_public_test.dart` |
| `M` | `test/unit_test/page/channel/channel_article_page_test.dart` |
| `M` | `test/unit_test/page/channel/channel_detail_actions_test.dart` |
| `M` | `test/unit_test/page/channel/channel_detail_event_test.dart` |
| `A` | `test/unit_test/page/channel/channel_detail_order_paid_sync_test.dart` |
| `A` | `test/unit_test/page/channel/channel_detail_paywall_fallback_test.dart` |
| `A` | `test/unit_test/page/channel/channel_detail_refund_sync_test.dart` |
| `M` | `test/unit_test/page/channel/channel_invitation_page_test.dart` |
| `M` | `test/unit_test/page/channel/channel_message_item_test.dart` |
| `A` | `test/unit_test/page/channel/channel_order_refund_sync_test.dart` |
| `A` | `test/unit_test/page/channel/channel_order_status_style_test.dart` |
| `M` | `test/unit_test/page/channel/channel_publish_bar_draft_isolation_test.dart` |
| `M` | `test/unit_test/page/chat/p2p_call_livekit_test.dart` |
| `M` | `test/unit_test/page/chat/p2p_call_preview_test.dart` |
| `A` | `test/unit_test/page/chat/widget/chat_ui_text_origin_test.dart` |
| `M` | `test/unit_test/page/contact/new_friend_s2c_failure_test.dart` |
| `M` | `test/unit_test/page/group/add_member_widget_flow_test.dart` |
| `A` | `test/unit_test/page/group/announcement/group_announcement_publish_delete_log_test.dart` |
| `A` | `test/unit_test/page/group/group_detail/group_edit_entry_gate_test.dart` |
| `A` | `test/unit_test/page/group/group_list/group_list_service_member_join_test.dart` |
| `A` | `test/unit_test/page/group/group_list/group_list_service_member_leave_self_test.dart` |
| `A` | `test/unit_test/page/group/group_list/group_list_service_member_leave_test.dart` |
| `A` | `test/unit_test/page/group/group_member_role_event_test.dart` |
| `M` | `test/unit_test/page/group/group_member_search_scope_test.dart` |
| `M` | `test/unit_test/page/group/group_role_rules_test.dart` |
| `A` | `test/unit_test/page/group/group_schedule_create_inflight_guard_test.dart` |
| `A` | `test/unit_test/page/group/group_task_create_inflight_guard_test.dart` |
| `M` | `test/unit_test/page/group/launch_chat_widget_flow_test.dart` |
| `A` | `test/unit_test/page/group/vote/group_vote_create_inflight_guard_test.dart` |
| `M` | `test/unit_test/page/mine/denylist/denylist_session_test.dart` |
| `A` | `test/unit_test/page/mine/storage_space/storage_space_page_test.dart` |
| `A` | `test/unit_test/page/mine/storage_space/storage_space_snapshot_test.dart` |
| `A` | `test/unit_test/page/passport/enterprise_notice_dialog_test.dart` |
| `A` | `test/unit_test/page/passport/web_login_ws_connect_test.dart` |
| `M` | `test/unit_test/page/personal_info/set_region/set_region_page_widget_support.dart` |
| `M` | `test/unit_test/page/search/search_chat_race_test.dart` |
| `M` | `test/unit_test/page/workspace/workspace_channel_detail_page_test.dart` |
| `A` | `test/unit_test/page/workspace/workspace_enterprise_picker_directory_test.dart` |
| `M` | `test/unit_test/page/workspace/workspace_groups_directory_test.dart` |
| `M` | `test/unit_test/page/workspace_shell/enterprise_shell_page_test.dart` |
| `A` | `test/unit_test/page/workspace_shell/single_workspace_display_test.dart` |
| `M` | `test/unit_test/service/account_notification_cleanup_test.dart` |
| `A` | `test/unit_test/service/asset_url_revocation_test.dart` |
| `A` | `test/unit_test/service/browser_schedule_notification_test.dart` |
| `A` | `test/unit_test/service/channel_s2c_refund_sync_test.dart` |
| `M` | `test/unit_test/service/channel_s2c_sync_test.dart` |
| `M` | `test/unit_test/service/channel_service_operations_test.dart` |
| `M` | `test/unit_test/service/channel_snapshot_sync_test.dart` |
| `M` | `test/unit_test/service/chat_network_session_test.dart` |
| `M` | `test/unit_test/service/creation_receipt/creation_receipt_contract_test.dart` |
| `M` | `test/unit_test/service/device_sync/device_sync_cursor_migration_test.dart` |
| `M` | `test/unit_test/service/e2ee/attachment_open_registry_test.dart` |
| `M` | `test/unit_test/service/e2ee/c2g_outbound_session_test.dart` |
| `M` | `test/unit_test/service/e2ee/metadata_visibility_inventory_test.dart` |
| `M` | `test/unit_test/service/e2ee/olm_protocol_test.dart` |
| `M` | `test/unit_test/service/e2ee/retry_session_generation_test.dart` |
| `M` | `test/unit_test/service/e2ee/secret_inventory_registry_test.dart` |
| `A` | `test/unit_test/service/enterprise_notice_inbox_test.dart` |
| `M` | `test/unit_test/service/group_edit_s2c_handler_test.dart` |
| `A` | `test/unit_test/service/group_peer_leave_test.dart` |
| `A` | `test/unit_test/service/group_session_service_forget_group_test.dart` |
| `A` | `test/unit_test/service/group_vote_service_test.dart` |
| `A` | `test/unit_test/service/journal_action_receipt_test.dart` |
| `M` | `test/unit_test/service/jpush_flutter_binding_test.dart` |
| `M` | `test/unit_test/service/message_delivery_durability_test.dart` |
| `M` | `test/unit_test/service/message_id_wire_preservation_test.dart` |
| `M` | `test/unit_test/service/message_offline_pagination_test.dart` |
| `M` | `test/unit_test/service/message_read_sync_plan_test.dart` |
| `M` | `test/unit_test/service/message_s2c_failure_retry_test.dart` |
| `M` | `test/unit_test/service/message_s2c_test.dart` |
| `A` | `test/unit_test/service/moment_feed_refresh_test.dart` |
| `M` | `test/unit_test/service/notification_payload_rules_test.dart` |
| `M` | `test/unit_test/service/offline_group_wire_test.dart` |
| `A` | `test/unit_test/service/schedule_invalidate_s2c_test.dart` |
| `M` | `test/unit_test/service/schema_contract_test.dart` |
| `M` | `test/unit_test/service/sqlite_fresh_schema_chrome_test.dart` |
| `M` | `test/unit_test/service/websocket_handshake_timeout_test.dart` |
| `A` | `test/unit_test/service/websocket_reconnect_idempotency_test.dart` |
| `M` | `test/unit_test/service/websocket_send_session_test.dart` |
| `M` | `test/unit_test/service/websocket_server_ack_test.dart` |
| `M` | `test/unit_test/service/ws_ack_forward_policy_test.dart` |
| `M` | `test/unit_test/service/ws_action_error_handling_support.dart` |
| `M` | `test/unit_test/smoke/route_registry.dart` |
| `M` | `test/unit_test/smoke/route_smoke_test.dart` |
| `M` | `test/unit_test/smoke/smoke_test_harness.dart` |
| `M` | `test/unit_test/store/api/fail_open_contract_test.dart` |
| `M` | `test/unit_test/store/api/fts_api_test.dart` |
| `M` | `test/unit_test/store/api/fts_web_identity_test.dart` |
| `M` | `test/unit_test/store/api/group_feature_api_id_compat_test.dart` |
| `M` | `test/unit_test/store/api/group_member_api_mute_test.dart` |
| `M` | `test/unit_test/store/api/group_wire_exact_test.dart` |
| `M` | `test/unit_test/store/attachment_profile_media_recovery_cases.dart` |
| `M` | `test/unit_test/store/attachment_upload_recovery_inventory_cases.dart` |
| `A` | `test/unit_test/store/model/feedback_model_test.dart` |
| `M` | `test/unit_test/store/model/message_model_test.dart` |
| `M` | `test/unit_test/store/model/misc_model_parse_test.dart` |
| `M` | `test/unit_test/store/repository/channel_cached_previews_test.dart` |
| `A` | `test/unit_test/store/repository/group_journal_role_test.dart` |
| `M` | `test/unit_test/store/repository/group_list_session_persistence_test.dart` |
| `M` | `test/unit_test/store/repository/group_member_mute_persistence_test.dart` |
| `A` | `test/unit_test/store/repository/group_member_repo_account_null_persistence_test.dart` |
| `M` | `test/unit_test/store/repository/group_repo_exact_id_test.dart` |
| `M` | `test/unit_test/store/repository/offline_conversation_atomic_test.dart` |
| `A` | `test/unit_test/tooling/riverpod_runtime_resource_release_matrix_test.dart` |
| `A` | `test/unit_test/tooling/riverpod_runtime_resource_release_test.dart` |
| `M` | `web/build_web.sh` |
