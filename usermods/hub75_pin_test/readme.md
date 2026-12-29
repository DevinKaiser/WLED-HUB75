# HUB75 Pin Test

Use this WLED usermod to trace signals from an ESP32-S3 through an ElectroDragon IDD1027 adapter with E wired to GPIO46. It needs a configured HUB75 output. The WLED bus keeps ownership of the pins and continues rendering while the test temporarily takes over the connector.

## Test one connected 64 × 64 panel

Keep all GPIO boxes unchecked. With power disconnected, verify the ribbon goes to the input header, the controller and panel share ground, and the ribbon carries pin 1 straight through. The table below describes the adapter. Confirm the panel separately. With the panel isolated and unpowered, check pins 4, 8 and 16 for continuity to panel power GND. If pin 8 is grounded, stop before connecting the adapter because it drives that pin. A pin without continuity to ground still needs identification.

From PowerShell in the project root, substitute the current controller IP if needed.

```powershell
./usermods/hub75_pin_test/Test-Panel.ps1 192.168.2.223 Bands
./usermods/hub75_pin_test/Test-Panel.ps1 192.168.2.223 Rows
./usermods/hub75_pin_test/Test-Panel.ps1 192.168.2.223 Off
```

Run one command at a time. The script replaces the current image, sets brightness to 32/255 and freezes the raw pixels using [WLED's individual pixel API](../../wled00/json.cpp). Off unfreezes the segment and turns WLED off. Reselect your preset to restore the previous effect. No presets are written.

* Bands should show four horizontal stripes starting at rows 0, 16, 32 and 48 in red, green, blue and yellow. Repetition every 16 rows within each half suggests checking E. Try Red, Green or Blue separately to compare the two RGB banks at rows 0 and 32.
* Rows shows short white lines starting at x = y for rows 0, 1, 2, 4, 8, 16 and 32. Each step from 1 through 16 exercises a different address bit, A through E.
* Under **Config → Usermods → HUB75 Pin Test**, click **Toggle clock phase** while viewing the same pattern. Confirm **Alternate clock phase** in Info. **Stop test** restores the configured edge. Neither button clears the pattern. Reboot also clears the temporary phase. If the alternate edge fixes shifted pixels, change **Reversed** under LED Preferences and reboot to make it persistent. See the [driver troubleshooting notes](https://github.com/mrcodetastic/ESP32-HUB75-MatrixPanel-DMA/issues/134).
* If both phases stay dark, check panel supply voltage at the input under load against its rating. Check CLK, LAT and active-low OE at the panel with a suitable scope or logic analyzer. Identify the column driver and row decoder before changing initialization. Some panels require a specific driver or a different protocol.

## Probe an output

1. Power down before disconnecting the LED panel. Leave it disconnected during testing, especially when testing active-low OE. Power the controller and adapter for measurement.
2. Go to **Config → Usermods → HUB75 Pin Test**. Check one or more signals. Each change takes effect immediately, including edits to the period and duty cycle. The numbers are physical connector positions. The GPIO number appears next to each checkbox.
3. Probe the selected outputs relative to pin 16 (GND). With the defaults, each selected pin is high for one second and low for one second. Multiple selections toggle together. The WLED Info panel reports the commanded level. If it shows **Waiting for HUB75 bus**, check the HUB75 output configuration and pin conflicts.
4. Click **Stop test** or clear all checkboxes to restore normal output before powering down to reconnect the panel. Closing the page leaves the test running. If a change is unconfirmed, reload the page and check the controller status.

**Save** remembers the timing for future sessions. Pin selections are temporary, even if you click Save. Every restart disables testing and returns control to the existing WLED startup configuration. Reload any open Usermods page after a restart.

If you moved the controller from a MoonHub adapter, check **Config → LED Preferences** for a saved relay on GPIO15. The IDD1027 uses that pin for G2. A conflict on one pin can prevent allocation of the entire HUB75 bus. With the IDD1027 connected and no relay on that pin, set the relay GPIO to unused and reboot. Check `/json/pins` for all 14 signals owned by HUB75.

| Setting | Default | Range |
| --- | --- | --- |
| Period | 2 seconds | 0.1–120 seconds in 0.1-second steps |
| Duty cycle | 50% | 0–100% HIGH in whole percentages |
| Outputs | All unchecked | 14 independently selectable signals |

At 0% a selected output stays low. At 100% it stays high. These settings are useful with a multimeter. Unselected outputs stay low during a test except OE, which stays high. WLED schedules the changes in its main loop, so short pulses can be delayed or missed under load.

## Connector order

| Odd pin | Signal | GPIO | Even pin | Signal | GPIO |
| --- | --- | --- | --- | --- | --- |
| 1 | R1 | 4 | 2 | G1 | 5 |
| 3 | B1 | 6 | 4 | Adapter ground (verify panel) | — |
| 5 | R2 | 7 | 6 | G2 | 15 |
| 7 | B2 | 16 | 8 | E | 46 |
| 9 | A | 18 | 10 | B | 8 |
| 11 | C | 3 | 12 | D | 42 |
| 13 | CLK | 41 | 14 | LAT | 40 |
| 15 | OE | 2 | 16 | GND | — |

The pin map comes from [IDD1027_PINS](../../wled00/bus_manager.h), the [ElectroDragon adapter guide](https://w2.electrodragon.com/Board-dat/IDD/IDD1027-dat/IDD1027-dat.md) and the [HUB75 connector table](https://w2.electrodragon.com/Tech-dat/Interface-dat/HUB75-DAT/HUB75-DAT.md). Pins 4 and 16 have no software controls. Other adapters may route E differently.

## Build

Add `hub75_pin_test` to `custom_usermods` in the local `idd1027_s3` environment alongside any existing usermods. It requires `WLED_ENABLE_HUB75MATRIX`, `IDD1027_S3_PINOUT` and the ESP32-S3 target. The implementation saves and restores the S3 GPIO matrix routes, including clock inversion, without tearing down the running LCD DMA driver. See [BusHub75Matrix::cleanup](../../wled00/bus_manager.cpp) for the S3 driver restart limitation.
