# MoonHub release baseline with HUB75 fixes

Base: official [WLED v16.0.1](https://github.com/wled/WLED/releases/tag/v16.0.1),
commit `29b389df1c1aaec6ff53aea742d17063b985906c`.
The firmware keeps the release's Arduino 2.0.18 / ESP-IDF 4.4.8 platform,
MoonHub pinout, octal PSRAM configuration, USB CDC, and pinned HUB75 driver.
The DMA driver pin is 3.0.14, commit
`f17fb7fe9d487e9643f919eb5aeedea8d9d1f8d7`.
The changes below come from the official `16_x` maintenance branch; the
development branch's general changes are not part of this baseline.

## Included backports

| Source | Change |
| --- | --- |
| [#5828](https://github.com/wled/WLED/pull/5828), `069a6767ee6608a11f3a7eb23746b66c7c3c6b41` | Allow exactly `MAX_LEDS`; avoid division by zero during configuration when no LEDs initialized; reduce color depth to 18 bits for fixtures above 192 x 64 pixels to reduce DMA memory pressure. Smaller fixtures retain 24-bit color. |
| [#5907](https://github.com/wled/WLED/pull/5907), `7aa6e2c0e79a80a33951cca159dea16f1d0ed5e1` | Correct Plasma Ball geometry on rectangular panels; cache row noise and skip adding black pixels. The performance improvement reported in the upstream PR has not been measured on this controller. |
| [#5908](https://github.com/wled/WLED/pull/5908), `134b43d4cf8f7abf5e52d13e6fdbc885ab4e68c2` | Fix large-panel coordinates, DNA Spiral freeze, effect scaling, Crazy Bees/Ghost Rider timing, and GEQ initialization and bounds. Includes the upstream interpolation helper. |
| [16_x build optimization](https://github.com/wled/WLED/commit/0aa07966cdbd1dcbbd35e28872ab49b1bbe6fc38) | Set `NO_FAST_FUNCTIONS` in the local build override to omit unused driver GFX helpers. The tracked `platformio.ini` stays identical to the release. |

Source patches are upstream backports, with one trailing space removed from a
changed line. No new effect algorithms were generated for this build.

The release already includes the double-gamma hotfix, 4-scan/chained-panel
mapping fixes, FM6124 selection, and S3 clock/Wi-Fi mitigation flags.
The 17.x global-buffer change ([#5744](https://github.com/wled/WLED/pull/5744))
is excluded: it changes pixel readback behavior and depends on the newer
pixel-buffer architecture. The 16.x buffer/readback path is retained.

The newer DMA driver [3.1.0](https://github.com/mrcodetastic/ESP32-HUB75-MatrixPanel-DMA/releases/tag/3.1.0)
was reviewed but is not selected. It includes a substantial DMA rewrite and
has a reported [ESP32-S3 double-buffer scan-line regression](https://github.com/mrcodetastic/ESP32-HUB75-MatrixPanel-DMA/issues/975).
That report uses a different application/framework and does not establish a
failure in this WLED configuration, but it is a reason to retain WLED's
release pin until the newer driver can be checked on the actual panels.

## Reproduce the local build

Create the gitignored `platformio_override.ini`:

```ini
[platformio]
default_envs = moonhub_release_hub75

[env:moonhub_release_hub75]
extends = env:esp32s3dev_16MB_opi_hub75
build_flags = ${env:esp32s3dev_16MB_opi_hub75.build_flags}
  -D NO_FAST_FUNCTIONS
```

Run `npm ci`, `npm run build`, and `npm test`, followed by
`pio run -e moonhub_release_hub75 -e esp32dev`.
The MoonHub release image is written to
`build_output/release/WLED_16.0.1_ESP32-S3_16MB_opi_HUB75.bin`.
This is a custom build based on the official release, not an unmodified
official release binary.

On this machine the isolated PlatformIO environment lives under
`docs/temp/pio`. Set `PLATFORMIO_CORE_DIR` to its absolute path and run
`docs/temp/pio/penv/Scripts/python.exe -m platformio` instead of `pio`.
Temporary tools, logs, and backups are locally excluded from Git.

## Validation and installation

Verified on 2026-11-06:

| Check | Result |
| --- | --- |
| `npm ci`, `npm run build` | Passed using the release lockfile. |
| `npm test` | 16 passed, 0 failed. An earlier attempt hit a temporary Windows file lock on a generated header; the unchanged retry passed. |
| `pio run -e esp32dev` | Passed; static RAM 81,536 bytes, application flash 1,298,577 bytes. |
| `pio run -e moonhub_release_hub75` | Passed; static RAM 45,476 bytes, application flash 1,244,953 bytes. |
| `git diff --check` | Passed. |
| `platformio.ini` comparison with `v16.0.1` | Identical. |

The isolated environment needed `pip` installed for the older platform's
dependency checks. No source change was needed for that setup issue.
Logs: `docs/temp/release-npm-test.log` and
`docs/temp/release-firmware-build.log`.

MoonHub binary: 1,245,424 bytes. SHA-256:

```text
c32a35bf09c65e00a553d63a847f32244ea92b4e52194c3e0c6f1a8f831a9082
```

The release's `[esp32_idf_V4]` instructions require a full flash erase when
moving from the currently installed ESP-IDF 5 build to this ESP-IDF 4 build.
The user explicitly approved the erase and installation after the backup
was verified. The old filesystem was not restored wholesale.

## Controller installation and Error 8 diagnosis

Installed on 2026-11-06 to ESP32-S3 MAC `98:c3:77:b3:94:18`, USB COM8.

- Saved all 16,777,216 flash bytes to the locally excluded file
  `docs/temp/backups/moonhub-98c377b39418-before-v16-20261106.bin`.
- `esptool verify_flash` matched the backup against the controller's flash.
  Backup SHA-256:
  `7dc2303b41e08674e94e55c74fc44057f24579e90048affdaf8f96a884760f4e`.
- Performed the approved full erase, then uploaded the MoonHub release
  build. All four written flash regions passed hash verification.
- USB serial confirmed WLED `16.0.1` running, with 8 MB PSRAM and initially
  257,088 bytes free heap. USB serial provisioning works on this build.
- Restored only the saved Wi-Fi credentials using Improv Serial. No
  credentials were printed. The controller connected at `192.168.2.223`.

The reported error was `Error 8: Effect RAM depleted`. The backup's
`cfg.json` had LED total `0`, an empty output list, and no effect presets.
The clean release installation also initially reported Error 8 with zero
configured LEDs, despite working PSRAM and substantial free heap.
`WS2812FX::show()` uses the same error code for a missing main pixel buffer;
the UI wording alone does not establish effect-memory exhaustion.

The default configuration path in `cfg.cpp` requires five slots for HUB75
geometry, while the MoonHub build supplies only a single default LED pin.
Its output-creation loop therefore exits without creating a default HUB75
output. This explains why manually configuring the output is necessary for
this build; no new generic default-geometry behavior was added here.

Configured one 64 x 64 HUB75 HS output (4,096 pixels), with geometry slots
`[64,64,1,1,1]`, RGB order, and a 64 x 64 matrix. The dimensions follow the
user's [panel link](https://www.aliexpress.com/item/1005009339507729.html),
whose [indexed listing](https://cs.pricearchive.org/aliexpress.com/item/1005009339507729)
identifies it as a P3 64 x 64 module; the live AliExpress page was not
accessible to the web reader.

After saving and rebooting, the same firmware reported 4,096 LEDs,
64 x 64 matrix dimensions, 8 MB PSRAM, and no error. Free heap was 167,452
bytes and free PSRAM was 8,288,879 bytes. The firmware binary did not change
between the unconfigured/error state and the configured/no-error state.
Thus the observed startup Error 8 was resolved through output setup, not
demonstrated to be fixed by the effect backports.

Brief device checks ran Solid, Plasma Ball, and DNA Spiral for approximately
nine seconds each at brightness 16/255. Three API samples per effect all
reported 4,096 LEDs, no error, and 43 FPS. Free heap stayed between 166,444
and 167,920 bytes; free PSRAM stayed at 8,288,879 bytes. These are
device-reported measurements on the single-panel configuration, not a
before/after performance comparison or a long-duration stability test.
Evidence: `docs/temp/release-runtime-checks.json`.

The controller was left on Solid at brightness 16/255 with a red test
color. Correct physical colors, scan mapping, and visible flicker still
require the user's visual confirmation. Saved output and matrix settings
were read back after configuration and reboot.

The intended later 2 x 2 arrangement is 128 x 128 (16,384 pixels). The
included maximum-pixel and DMA-memory fixes apply to that size, but a
four-panel layout has not been tested on this controller.
