# Matrix Weather Clock

An ESP32 usermod for a **32-column × 8-row** matrix. Adds the **Weather Clock** effect:
a persistent 24-hour `HH:MM` clock on the left, with alternating weather icon and
temperature on the right. Uses WLED's local time, timezone/DST settings, segment
mapping, brightness, and power controls. No additional GPIOs or API keys are needed.

## Width verification

Widths below include inter-character spacing, but no trailing space. They were
checked for every minute from `00:00` to `23:59` against the **compiled font headers**
in `wled00/src/font/`, using the same width calculation as `mode_2Dscrollingtext`
in `wled00/FX.cpp`. Custom fonts and rotated text have different widths.

| Built-in font | Height | Maximum HH:MM width | Space left after a 1-column gap |
| --- | ---: | ---: | ---: |
| Tom Thumb (font 0) | 6 | 19 | 12 |
| TinyUnicode (font 1) | 8 | 21 | 10 |
| Console (font 2) | 8 | 26 | 5 |
| C64 (font 3) | 9, too tall | 30 | 1 |
| 5×12 (font 4) | 12, too tall | 26 | 5 |

The existing `#HHMM0` token already emits one colon, not two colon characters.
Tom Thumb allocates three columns to that glyph. This usermod reuses its digits
but draws the colon as one column, giving **17 + 1 + 14 = 32 columns**:

```text
0......6 7 8 9 10....16 17 18...........31
   HH      :     MM    gap    weather
```

Four 3-pixel digits + four 1-pixel internal gaps + one 1-pixel colon = 17.
The clock stays the same width at every time of day, including leading zeros.
The original Scrolling Text effect and its fonts are unchanged.

A 7-column icon + gap + two 3-column digits + degree mark requires 18 columns;
signed temperatures need more. The 14-column widget therefore rotates between
icon and temperature. Negative readings and three-digit Fahrenheit readings fit.
Negative three-digit readings use a compact minus and omit the degree mark.
Temperatures are rounded to whole degrees; select Celsius or Fahrenheit in settings.

## Build and setup

1. Add `matrix_weather` to `custom_usermods` in your local, ignored
   `platformio_override.ini`. For a generic ESP32:

   ```ini
   [env:esp32dev]
   custom_usermods = matrix_weather
   ```

   Preserve any other usermods you need in that list. Use the environment matching
   your actual board; this module requires ESP32 and 2D support.
2. Run `npm ci`, `npm run build`, `npm test`, then `pio run -e esp32dev`.
   Use PlatformIO Core 6.1.14 or newer for the configured ESP32 platform.
3. Flash the resulting firmware using your normal WLED procedure.
4. In **Config → 2D Configuration**, configure a 32×8 matrix with your panel's wiring
   orientation and serpentine setting. Use one segment covering the full matrix,
   with grouping 1, spacing 0, no transpose, and no mirroring. The effect requires
   an effective segment size of exactly 32×8; other dimensions display black.
5. In **Config → Time & Macros**, enable NTP and choose your timezone. The effect
   always uses 24-hour time, regardless of the general AM/PM preference. Until a
   plausible date is set, the clock shows `--:--`.
6. In **Config → Usermods → MatrixWeather**, set your decimal latitude and longitude,
   choose `fahrenheit` if desired, and enable the module. Save settings.
7. Select **Weather Clock** from the effect list. The first color controls the clock;
   the second controls temperature (black falls back to the clock color).
   Save a preset and select it as your boot preset if desired. Other clock overlays
   should be disabled to avoid drawing over this effect.

| Setting | Default | Meaning |
| --- | --- | --- |
| `enabled` | false | Enables fetching and rendering; configure your location first |
| `latitude` | 0 | Decimal degrees, −90 to +90 |
| `longitude` | 0 | Decimal degrees, −180 to +180 |
| `fahrenheit` | false | False = Celsius; true = Fahrenheit |
| `pageSeconds` | 5 | Seconds per icon/temperature page; clamped to 2–60 |

## Weather and failures

Data comes from [Open-Meteo](https://open-meteo.com/), using its
[current weather API and WMO condition codes](https://open-meteo.com/en/docs).
These are model-based current conditions, not a local sensor reading. Follow the
provider's [terms and attribution requirements](https://open-meteo.com/en/terms),
including the applicable restrictions on its public API.

The device sends latitude/longitude to the fixed `api.open-meteo.com` endpoint
over HTTP. No credentials are stored or transmitted. Public weather responses are
not authenticated; this widget is for display only. It needs internet access.

The usermod fetches immediately when enabled and connected, then every 15 minutes.
Failures retry after one minute. Fetching runs on a separate task with a 12 KiB
stack, bounded reads, timeouts, and single-item queues. It never performs network
I/O inside the LED effect. Responses over 4 KiB, incomplete JSON, invalid weather
codes, and invalid temperatures are rejected. A settings change discards any
in-flight response for the old location.

The icon distinguishes clear day/night, partly cloudy, overcast, fog, rain/drizzle,
snow, and thunderstorms. Failed requests preserve the last good reading for up to
one hour, then show amber `--`. Before the first successful request, amber `--`
also appears. The Info page reports the module's status. Weather is not persisted
to flash, so a reboot waits for a new reading.

Sunrise, sunset, and forecast pages are not included in this version.

## Validation and attribution

Run the font compatibility check with:

```sh
node --test usermods/matrix_weather/layout.test.cjs
```

The usermod follows `usermods/EXAMPLE` for lifecycle/configuration and
`usermods/user_fx` for effect registration. It uses the existing public-domain
[Tom Thumb font](https://robey.lag.net/2010/01/23/tiny-monospace-font.html) through
WLED's FontManager. Weather pixel art is original. This implementation and its
documentation were AI-generated; source blocks carry the repository's AI markers.

Compilation and font checks do not replace testing on a physical matrix. Check
`00:00`, `11:11`, `23:59`, negative temperatures, Fahrenheit, reboot before NTP,
network failure/recovery, and your panel's orientation after flashing.
