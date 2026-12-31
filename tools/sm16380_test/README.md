# SM16380SH on the IDD1027

## WLED firmware

Use **idd1027_sm16380** for WLED on the ESP32-S3 N16R8 with E jumpered to
GPIO46. Copy its environment from [platformio_override.sample.ini](../../platformio_override.sample.ini)
into the local `platformio_override.ini` if missing. Set `default_envs = idd1027_sm16380`
in the local `[platformio]` section to make it the default.

```sh
npm ci
npm run build
pio run -e idd1027_sm16380
```

The application image is `.pio/build/idd1027_sm16380/firmware.bin`.
Use PlatformIO's USB Upload task for this environment to replace the diagnostic.
Back up existing settings and presets first. Standard HUB75 builds use a
different panel protocol. Keep GPIO probes disabled during scans.

On a fresh installation or with an empty saved output list, WLED creates one
HUB75 Half Scan output with 4096 pixels, geometry `[64,64,1,1,1]` and RGB order.
The default matrix is 64 × 64, horizontal, top left, progressive. Startup
brightness defaults to 8/255. Saved outputs, matrix settings and startup
brightness take precedence. Check these before testing an existing installation.
Use only upright 64 × 64 half-scan modules. One, two or four modules can
share one ribbon chain. The controller goes to the **top left**, then
top right, bottom right and bottom left. Leave the lower modules upright.

### Check switching between raw pixels and effects

On a controller with the HUB75 Row Test preset, keep brightness at 16 or
lower. Select Matrix Test 2x1, then recall Row Test once. The row pattern
should appear on the first press. In `/json/state`, segment 0 should have
`frz:true` because the preset writes individual pixels with `i`.

Select Matrix Test 2x1 once. Expect two numbered boxes and `frz:false`.
Repeat with World Map Sun, then with Solid (the same mode ID as Row Test).
The picker should resume rendering even when the mode ID stays the same.
On the SM16380 build, a frozen segment with all three colors black gets
WLED's default primary color when leaving the test via the effect picker.
To keep a segment paused when setting an effect via JSON, send `frz:true`
in the same segment object.

### Setting up a chain

In **LED Preferences**, use one HUB75 Half Scan output, start 0, panel
dimensions 64 × 64. Set the count and rows × columns from the table, save
and reboot. Under **2D Configuration** use **one logical panel** with the
canvas dimensions below, starting at top left, horizontal and progressive.
The driver handles the cable turn. Do not also enable serpentine mapping.
Use a segment spanning the entire canvas and check any boot preset bounds.

| Layout | Panels | Rows × columns | Output geometry | Canvas | Pixels |
| --- | ---: | --- | --- | --- | ---: |
| 1×1 | 1 | 1 × 1 | `[64,64,1,1,1]` | 64 × 64 | 4,096 |
| 2×1 | 2 | 1 × 2 | `[64,64,2,1,2]` | 128 × 64 | 8,192 |
| 2×2 | 4 | 2 × 2 | `[64,64,4,2,2]` | 128 × 128 | 16,384 |

Chains require working octal PSRAM. DMA descriptors stay in internal RAM.
Each external buffer uses 139,584 bytes for two panels or 270,656 bytes for
four. At 8 MHz the nominal complete frame rates are about 115 and 59 Hz.
These are calculated rates. Chained output has been checked in software,
and still needs physical verification.

### Checking a logical layout

Select a full 2D segment and search Effects for **Matrix Test**. The picker
shows Solid and effects marked as 2D-capable, including dual-mode effects.
Strip-only modes remain available for strip segments and existing presets.

| Effect | Expected arrangement for 64 × 64 tiles |
| --- | --- |
| Matrix Test 2x1 (223) | 128 × 64 with red 1 and green 2 from left to right |
| Matrix Test 2x2 (224) | 128 × 128 with blue 3 and amber 4 below 1 and 2 |

Numbers are white and the borders identify each tile by color. Each white
corner belongs at the top left. The bottom bars run red, green, blue, white.
Enable **Sweep** to follow the crosshair across the seams. A line should
continue on the adjacent tile without flipping or jumping. The effects divide
the current segment into equal regions, so a single 64 × 64 display previews
the layout. They do not change the configured output or wire up extra panels.

The standalone [GPIO test](../../wled00/src/sm16380/scan.h) worked at normal
speed and flickered with extra delays. Under WLED, software refresh produced
intermittent bright bands. The [DMA driver](../../wled00/src/sm16380/dma.h)
uses the S3 LCD peripheral at 8 MHz with binary A–E. For one panel,
two internal RAM buffers hold 36,864 words each (147,456 bytes
total, plus descriptors). Hardware repeats complete scans while WLED prepares
new pixels. The nominal single-panel page rate is about 217 Hz, independent of WLED's
reported animation FPS. Check low-brightness solids, moving text and off/on
with Wi-Fi active. Verify the four corners and the split at row 32.

### Check the DMA frame boundary

The first 24 clocks of the restart finish row 31. Address zero begins at
clock 24 and the default four-clock GCLK start pulse begins at clock 52. Row 1 starts
at clock 152. The restart replaces the end of the scan padding. On a logic
analyzer, expect one rising GCLK edge every 128 DCLK cycles, even across
VSYNC. Check 31 → 0 → 1 on A–E with 28 clocks from each address change to
the rising edge. The standalone GPIO test uses a separate timing sequence.

Use one untransformed segment spanning the matrix, with transitions off.
Choose Matrix Test 2x1 or 2x2, select white at brightness 8/255 and enable
Probe. With Sweep off, X and Y are zero-based coordinates clamped to the
segment. Full row ignores X. Compare rows 0, 1, 30, 31, 32, 33, 62 and 63.
On a second vertical tile repeat with 64 added to Y. Enable Sweep to step
through rows or individual pixels. Check that only the selected region
lights and the last row wraps to the first. Compare Solid red, green, blue
and white at 8 and 16/255 with fixed camera exposure to check uniformity.

Compile [the host check](../sm16380_test_check.cpp) with a C++14 compiler or
newer and assertions enabled. It compares WLED's encoded red stripes with the
diagnostic payload byte for byte and decodes every pixel at multiple brightness levels.
It also checks two successive DMA pages for one, two and four panels.
Physical orientation and flicker still require a panel.

### Isolate the start of grayscale data

With Solid white at 1/255, use the same camera position for each delay.
Select a manual shutter speed and ISO if available. Run the following
from the repository root with the controller's address.

```powershell
./tools/sm16380_test/Test-Delay.ps1 -Device wled.local
```

The script waits for confirmation at 0, 4, 8 and 10 channel slots, then
restores zero on completion or Q. It leaves colors and brightness alone.
If disconnected during the test, reboot the controller to reset the delay.
For manual tests POST `{"smDelay":4}` to `/json/state`. Integer settings
0 through 10 are accepted. GET the same endpoint for the applied value
(-1 means no completed diagnostic page yet or a failed handoff).

Each slot moves the RGB data and pixel latches by 64 DCLK cycles per
panel after the register commands. The added gap comes from the trailing
padding. On a two-panel chain one slot is 128 clocks. A–E, GCLK, register
commands, row order and page length stay fixed. Compare the dim columns
in each 16-column group on rows 0 and 32 with the rows immediately below.
Record whether the ten-column dip shrinks, shifts, or stays put. A change
would indicate sensitivity to transfer timing. An unchanged pattern would
leave other timing and driver configuration effects open.

### Recover a panel that missed startup

The scanner cycles through all 30 registers even while the image is
stationary. A panel powered after startup can miss the T2 and T5 passes.
As a temporary workaround, the controller replays T2 at ten seconds
of uptime, holds it for two seconds, then holds T5 for two seconds
before returning to T6. Changes occur on DMA page boundaries. Effects
keep running and the panel may visibly change color or brightness.
Any explicit startup or delay test cancels the automatic sequence for
the rest of that boot.

For a late-power test, have the panel powered and ready before ten
seconds. Inspect Matrix Test after fifteen seconds and again after
thirty seconds. The sequence should run only once. If the panel missed
the replay or the defect persists, select Matrix Test at 1/255 and run
the following from the project root with T6 active.

```powershell
./tools/sm16380_test/Test-Startup.ps1 -Device wled.local -Recover
```

This requires active T6. The script holds T2 and T5 for two seconds each
after the controller acknowledges each profile, then requests T6 again.
The image remains live and brightness may change during the test. The
controller cannot confirm what the panel received. Record which step,
if any, restores the borders and digits. Compare with a controller reset
while the panel is already powered.

### Compare GCLK startup and row-zero address timing

On boot the DMA worker keeps pixel data black for a full T2 register
pass, a full T5 pass starting with register 0x16, and one T6 page. It
then accepts the latest image. This follows the profile order of the
interactive comparison without reproducing the time between prompts.
The first completed T6 page enables the normal status report.

For cold-start testing, power up the controller and panels together
and check Matrix Test before running the script. Compare the tile
outlines, numbers, RGBW bars and row 31/32 split with a controller-only
reset and with the display after the comparison script. Record whether
any mismatch persists after startup. Check World Map Sun as well.

To compare T2, T5 and T6 at the same
brightness, run the command below with the controller's address.
Finishing this comparison leaves T6 active. Q restores T0 until reboot.
Keep camera exposure and white balance locked when comparing colors.

```powershell
./tools/sm16380_test/Test-Startup.ps1 -Device wled.local -CompareCombined
```

Use Solid white at 1/255 with no animation, transitions or nightlight.
Keep the camera still and lock shutter speed and ISO. From the project root,
replace the hostname with the controller address.

```powershell
./tools/sm16380_test/Test-Startup.ps1 -Device wled.local
```

Take one photo per prompt in order. Each profile starts with zero data delay.
The first GCLK rising edge stays at clock 52. The row-1 address starts at
clock 152 and the subsequent +1 address sequence stays fixed.

| Photo | GCLK high in DCLK cycles | Row zero starts at clock | Register 0x16 |
|---|---:|---:|---|
| T0 | 12 | 24 | 0x00 |
| T1 | 8 | 24 | 0x00 |
| T2 | 4 | 24 | 0x00 |
| T3 | 12 | 8 | 0x00 |
| T4 | 12 | 44 | 0x00 |
| T5 (optional) | 12 | 24 | 0x30 |
| T6 (boot default) | 4 | 24 | 0x30 |

Add `-IncludeRegister` to append T5. This substitutes the one differing
word in the [RP2040 SM16380SH table](https://github.com/board707/DMD_STM32/blob/dev-V2/DMD_SPWM_Driver_RP.h#L705-L709).
The function of these bits has not been confirmed. Stop with Q if an image
shifts, flickers or becomes unexpectedly bright. The original T0–T4
sequence with or without T5 restores T0 when finished. Reboot returns to T6.

POST `{"smTest":0}` through `{"smTest":6}` to `/json/state` for manual
selection. The response from GET reports the last completed DMA setting,
not a measurement of panel output. A positive delay and a startup profile
are mutually exclusive. The inactive control reports -1. Both read zero
at baseline. Compare columns 0–9 and 10–15 in each repeating group on
rows 0 and 32 against the row below. Confirm row placement separately
using Matrix Test Probe, especially rows 31, 32 and 63.

### Hardware validation

On 2026-12-29 the operator confirmed a stable row-test pattern at brightness
16/255 on one 64 × 64 panel with Wi-Fi active. The WLED 16.1.0 application
image had SHA-256 `7dcefa313a6b127ec9b79234275d93bdb31342e043d90621059b7882d12a921f`.
If an existing installation stays blank, check both the output dimensions
and the 2D layout. A saved 64 × 32 output prevented the driver from starting
even though the layout showed 64 × 64.

## Standalone diagnostic

Experimental ESP32-S3 N16R8 firmware for one 64 × 64, 1/32-scan panel on the
IDD1027. It uses the [IDD1027_PINS wiring](../../wled00/bus_manager.h)
and assumes binary A–E addressing. The [HX6016 listing](https://github.com/board707/DMD_STM32/wiki/Led_drivers)
suggests a 138-type decoder. The exact HX6016SP wiring remains unverified.
The open-circuit resistance measurements alone cannot establish the pinout.

### Build in VS Code

The local `platformio_override.ini` contains this environment. For a new checkout
append the following section to that local file without changing the default.

```ini
[env:sm16380_test]
extends = env:esp32s3dev_16MB_opi
build_flags = -D ARDUINO_USB_CDC_ON_BOOT=1
lib_deps =
custom_usermods =
extra_scripts = pre:tools/sm16380_test/source.py
```

Follow the repository's npm preparation steps. In VS Code select PlatformIO →
Project Tasks → sm16380_test → General → Build. Refresh the project or reload
the window if the new environment is absent. Check the selected target before
uploading. The binary is in `.pio/build/sm16380_test/firmware.bin`.

**Uploading replaces the running WLED application.** Back up settings and
presets first. Use USB and the target's Upload task. The diagnostic inherits
the same 16 MB partition layout as idd1027_s3 and does not mount the filesystem.
It has no Wi-Fi, web UI or OTA. Restore WLED over USB with the idd1027_sm16380 target.
Avoid erase-flash and filesystem uploads.

## Bench sequence

Use a current-limited supply and a common ground. Power down before changing
connections. Start with a single panel. Expect narrow red stripes across both
halves after a black initialization cycle. Stop power if the panel draws
unexpected current or lights continuously at high brightness.

Open the USB serial monitor at 115200 baud. Send one lowercase character at a
time. Newlines are ignored. Settings are temporary and reset at power-up.

| Key | Action |
| --- | --- |
| `?` | Print the commanded state and help |
| `r`, `g`, `b` | Select both banks of one color |
| `u`, `l` | Red on the upper or lower bank alone |
| `x` | Write black and keep scanning |
| `s` | Toggle extra setup and high time on the data clock |
| `e` | Toggle E between binary addressing and held low |

For a blank display, try `s`, then `e`, then `s`, then `e` to compare all four
combinations and return to the starting state. Record any flash or row changes.
Repeated 16-row blocks when E is low suggest that E participates in row selection.
No difference with a dark panel is inconclusive.

## Scope and verification

The [RP2040 reference](https://github.com/board707/DMD_STM32/blob/dev-V2/DMD_SPWM_Driver_RP.h)
provides the protected register sequence, grayscale serialization and scan
timing. This test generates pulses in software. Interrupts and frame boundaries
can stretch clocks. A failed test cannot rule out the chip or prove a bad panel.
The host check in [sm16380_test_check.cpp](../sm16380_test_check.cpp) tests the
encoded stream independently of the ESP32. It cannot verify physical pulse widths.
