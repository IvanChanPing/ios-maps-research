# RE-008 findings

| ID | Claim | Evidence | Status |
|---|---|---|---|
| RE-008-C1 | The STYL match tree reaches only `SubMuni-BuildingNumber.*` (styles 4928–4935, which inherit `BuildingNumber-Base` 4868). All 28 paths require attr 5 = 3 (chapter-30 point feature) AND attr 6 = **190 or 191** (14 paths each). Remaining attributes pick the variant: 65605 (0 muted, 1 driving/nav, 2 normal), 65537 (0 light, 1 dark), 65536/65590 (nav). `BuildingNumber-Base` itself is never matched directly. | outputs/styl_paths.json | verified |
| RE-008-C2 | PID 91 (visible) resolves to 0 for z10–15 and to the default (visible) from z16 up, for 4928 and 4930. | outputs/visibility_pid91.json | verified |
| RE-008-C3 | Live tiles (manifest version 20343536): tilesets 13 and 68 cover z≤17 only (z18 not covered). Type-191 points appear only in Japan: Shinjuku z17 = 108 in both 13 and 68, Nakano 55, Osaka 60, Setagaya 8; z16 = 0. Their labels are building **names** (歌舞伎町ビル, サンメイトビル, 大阪松竹座 …; attrs {5:3, 4:10, 6:191}). Type 190 = 0 in every sample. Style 56 never carries 190/191. NYC, Berlin, Paris, London, Seoul and Taipei z17 = 0 of either. | outputs/probe_tiles_run.txt, outputs/probe_cities_run.txt, raw/tile_sha256.txt | verified (sample) |
| RE-008-C4 | Earlier "no address records" result is explained by searching only type 190 in US tiles. Sampled US/EU vector tiles carry no house-number points, so there is no vector-tile source for US-style house numbers in this data. | C1 + C3 | verified (sample) |
| RE-008-C5 | Tileset **1** (the base tile the app already fetches; z≤14) carries Japan's address hierarchy as chapter-30 points with attr 5=3: type **189** = block number → `SubMuni-Block.*`, **182** = chōme → `SubMuni-Chome.*`, **181** = ōaza → `SubMuni-Oaza.*` (each also matches `Territory-Generic-Picked/Search`). Shinjuku z14: 550 / 14 / 17 (labels '11','31','27'…, '2丁目', '歌舞伎町'); Osaka z14: 598 / 62 / 24; z12 has 181/182 only. NYC, Berlin, London z12/z14 = 0. The current app decoder keeps only types 2/3/187/190, so it discards these. | outputs/probe_style1_subMuni_run.txt | verified (sample) |

## Not established
- Type 190 meaning (none observed); a region where it occurs (e.g. other JP prefectures, China/Korea) was not found in this sample.
- Whether iOS gets US house numbers from another service (search/place card) at runtime — not part of vector tiles sampled.
- One run returned an identical 58,999-byte tile for every coordinate (served from an edge cache); the probe now flags duplicate tile hashes across coordinates (none in the recorded run).
- Intermittent `HTTP 403: missing accesskey` on tilesets 13/68 during a burst of ~60-style fetches; header-HMAC alone succeeded on retry; the probe falls back to the CDN accessKey signing on 403. Cause not determined.
- Probes import Codex's collector at its on-box path (iosmaps-native-poi worktree); replay elsewhere needs that file.
