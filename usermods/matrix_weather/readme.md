# Matrix Weather Clock

ESP32 weather-clock usermod for a **32-column x 8-row** matrix. Select the
**Weather Clock** effect after enabling the module. It follows WLED's power,
brightness, segment mapping, and clock timezone settings.

## Upgrade and quick setup

Flash the updated firmware, open **Config -> Usermods -> MatrixWeather**, and save
settings. Your existing location, enabled state, units, and page duration are retained.
New options receive defaults automatically.

**Full-size mode is now the default**, including on upgrade from the original
compact version. It alternates a large clock with a large weather page. Uncheck
`fullSize` to restore the original side-by-side layout. Temperature now has its own
`temperatureColor` setting (default white); the effect's segment color controls the
clock and labels only. This replaces the original second-segment-color behavior.

Suggested starting settings:

- `fullSize`: on; `clockSeconds`: 8; `pageSeconds`: 5.
- `showSunrise`, `showSunset`, `temperatureScale`: on if wanted.
- Choose `forecast24h`, `forecast3d`, or `forecast7d` independently; seven days takes
  precedence if both daily options are checked.
- Enable `iconTest` to inspect all icons, then disable it for normal operation.
- Save a WLED preset and choose it as your boot preset to restore the selected effect.

Enabling the usermod does **not** automatically change the selected effect.
Configure NTP and your timezone in **Time & Macros**. Solar and forecast times use
the weather location's timezone, resolved by Open-Meteo (including DST); choose the
same timezone in WLED for consistent clock and weather dates.

## Display options

| Setting | Default | Meaning |
| --- | --- | --- |
| `enabled` | false | Enable rendering and weather fetching |
| `latitude`, `longitude` | 0, 0 | Decimal degrees; set your location before enabling |
| `fahrenheit` | false | Display Fahrenheit instead of Celsius |
| `fullSize` | true | Alternate large clock and large weather; false restores compact mode |
| `clockSeconds` | 8 | Duration of each clock page, 2-60 seconds |
| `pageSeconds` | 5 | Duration of each other page, 2-60 seconds |
| `showSunrise` | false | Today's sunrise, up arrow and local HH:MM |
| `showSunset` | false | Today's sunset, down arrow and local HH:MM |
| `forecast24h` | false | 24-hour temperature graph plus four forecast checkpoints |
| `forecast3d` | false | Three daily forecasts, including today |
| `forecast7d` | false | Seven daily forecasts, including today; supersedes `forecast3d` |
| `iconTest` | false | Replace normal pages with the 14-icon diagnostic cycle |
| `showDate` | false | Large MM/DD date page |
| `showFeelsLike` | false | FEELS label followed by apparent temperature |
| `animateIcons` | true | Moving precipitation and pulsing sun/lightning |
| `blinkColon` | false | Blink clock colon every second; solar/forecast colons stay steady |
| `nightStart`, `nightEnd` | 22, 7 | Local-hour dimming schedule, 0-23; equal hours disable it |
| `nightBrightness` | 100 | Percent of WLED brightness during night hours, 1-100; 100 disables dimming |

Night dimming applies to the entire effect without changing the global WLED
brightness. It waits for valid local time. WLED's normal power control still works.

Full-size mode uses the built-in 8-pixel Console font. The clock reserves **25
columns** and is centered. Current weather shows a 7x7 icon alongside the large
rounded temperature. Negative and three-digit readings fit; extremely long readings
omit the degree mark. Units are selected in settings rather than appended to each number.

Compact mode retains **17 clock columns + 1 blank column + 14 weather columns**.
The compact weather tile alternates its icon and temperature. Optional date, solar,
feels-like, and forecast pages use the full panel even when compact mode is selected.

## Temperature colors

| Setting | Default | Meaning |
| --- | --- | --- |
| `temperatureColor` | `#FFFFFF` | Fixed temperature color when the scale is disabled |
| `temperatureScale` | false | Enable a continuous three-stop RGB temperature scale |
| `scaleColdC` | 0 | Cold threshold in Celsius |
| `scaleMildC` | 20 | Middle threshold in Celsius |
| `scaleHotC` | 35 | Hot threshold in Celsius |
| `coldColor` | `#0080FF` | Color at/below the cold threshold |
| `mildColor` | `#00FF80` | Color at the middle threshold |
| `hotColor` | `#FF3000` | Color at/above the hot threshold |

Values between stops blend smoothly. Thresholds **always use Celsius**, even when
numbers are displayed in Fahrenheit, so toggling units does not change color meanings.
For Fahrenheit-based thresholds convert using `(F - 32) / 1.8` before entering them.
The scale applies to current, feels-like, forecast low/high, and graph temperatures.
Clock/label colors never affect it. `#000000` intentionally hides temperature pixels.
Colors must be exactly `#RRGGBB`; invalid values use defaults. Thresholds must be
finite, between -150 and 150 Celsius, and strictly cold < mild < hot. An invalid
scale preserves the last valid scale (the defaults after a reboot).

## Forecast pages

The **24H** title introduces a relative temperature graph: 24 hourly samples run
left to right, warmer values higher, with bottom tick marks six samples apart.
The vertical scale follows that forecast's minimum and maximum; it is a trend
rather than a numbered axis. Flat forecasts form a horizontal line.

Four checkpoint cards show the sixth, twelfth, eighteenth and twenty-fourth hourly
samples. Each card first displays **F HH:MM** (the forecast's local hour), followed
by its condition icon and temperature. The request starts at the current hour;
these are not promises of exact +6/+12/+18/+24-hour offsets.

Daily cards show the **weekday and condition icon**, then **L** with the day's low,
then **H** with the high. Seven-day selection includes today through six days ahead.
A clock page precedes every hourly and daily card group, so long rotations regularly
return to the time. Every label/value has its own `pageSeconds` duration.
Missing or malformed forecast entries show `--`; they do not become zero forecasts.

Sunrise/sunset pages show `--:--` if an event is unavailable, including polar day/night.
A new request is scheduled at local midnight to refresh dates and solar events.

## Icon test

Test mode requires the usermod enabled and Weather Clock selected, but needs no
weather response or NTP. It suppresses new network requests while active (an existing
request may finish). Each icon stays for `pageSeconds` and is numbered `I01`-`I14`:

1. Clear day
2. Clear night
3. Partly cloudy day
4. Partly cloudy night
5. Overcast
6. Fog
7. Drizzle
8. Rain
9. Freezing precipitation
10. Snow
11. Thunderstorm
12. Hail/thunderstorm with hail
13. Sunrise
14. Sunset

The solar-time pages use compact up/down arrows beside their clocks; the test also
shows the full solar icon artwork. Disable `iconTest` to resume the normal sequence.

## Original clock width verification

The compiled font headers were checked at every minute from 00:00 to 23:59 using
Scrolling Text's glyph-width/spacing calculation. Width excludes trailing spacing.
Custom fonts and rotated text may differ.

| Built-in font | Height | Maximum HH:MM width | Space after a 1-column gap on 32 columns |
| --- | ---: | ---: | ---: |
| Tom Thumb (0) | 6 | 19 | 12 |
| TinyUnicode (1) | 8 | 21 | 10 |
| Console (2) | 8 | 26 | 5 |
| C64 (3) | 9, too tall | 30 | 1 |
| 5x12 (4) | 12, too tall | 26 | 5 |

The normal `#HHMM0` token already has one colon character. This usermod draws a
one-column colon: Tom Thumb becomes 17 columns, Console becomes 25. The original
Scrolling Text effect and built-in fonts are unchanged.

## Build and matrix setup

Add the usermod to your local, ignored `platformio_override.ini`, preserving any
other usermods you use:

```ini
[env:esp32dev]
custom_usermods = matrix_weather
```

Use the environment matching your ESP32 board. ESP8266 and builds with 2D disabled
are unsupported. Run `npm ci`, `npm run build`, `npm test`, then
`pio run -e esp32dev` with PlatformIO Core 6.1.14 or newer. Flash normally.

Configure your panel as 32x8 with the correct wiring/serpentine orientation. Use a
single full-panel segment with grouping 1, spacing 0, no transpose and no mirroring.
The effective segment size must be 32x8; other sizes display black. Disable other
clock overlays to avoid drawing over the effect. Until NTP/manual time establishes
a plausible date, the clock shows `--:--`.

## Data, failures and resource use

Weather data is from [Open-Meteo](https://open-meteo.com/), using its
[current/forecast API and WMO codes](https://open-meteo.com/en/docs). Conditions are
model-based, not a local sensor reading. Follow the provider's
[terms and attribution requirements](https://open-meteo.com/en/terms).

Requests send coordinates to the fixed `api.open-meteo.com` endpoint over HTTP.
No keys or credentials are stored or sent. Public responses are not authenticated;
this is a display feature. Internet access is required for weather.

Weather refreshes every 15 minutes, with one-minute retries on failure and an extra
refresh after local midnight. A background task has a 12 KiB stack, single-item
queues, and bounded network reads. Fetching temporarily allocates an 8 KiB body
buffer and 12 KiB JSON document; these are released after each request. Network I/O
and parsing never run in the LED effect. Responses are capped at 8 KiB and parsing
checks allocation errors, dates, temperature ranges, WMO codes and array entries.
The arrays hold at most 24 hourly and seven daily entries.

Failures retain the last good result for up to one hour, then amber `--` replaces
weather. The clock continues. Invalid optional forecast entries do not discard good
current conditions. Changing location/enabled state invalidates in-flight results;
display-only settings preserve fetched data and restart the page sequence. Weather
is not persisted to flash. The Info page reports fetching, stale, worker and test status.

## Validation and attribution

`npm test` includes `usermods/matrix_weather/layout.test.cjs` for font compatibility.
Two native C++ tests exercise the actual parser and extracted renderer with the
bundled ArduinoJson/TimeLib and real WLED font bitmaps. Run from the repository root
using an MSVC developer shell (or equivalent C++17 compiler):

```sh
node tools/matrix-weather-extract.cjs
cl /EHsc /std:c++17 /Itools/test-support tools/matrix-weather-test.cpp /Fe:.pio/weather-test.exe /Fo:.pio/weather-test.obj
cl /EHsc /std:c++17 /Itools/test-support tools/matrix-weather-render-test.cpp /Fe:.pio/weather-render-test.exe /Fo:.pio/weather-render-test.obj
.pio/weather-test.exe
.pio/weather-render-test.exe
```

An optional JSON response path passed to `weather-test.exe` validates a complete
provider fixture. Renderer checks cover all clock times, C/F extremes, compact gutter,
all pages/icons, independent colors and intentional black. It also generates SVG
previews under `.pio/`. The extraction script deliberately fails if its source
boundaries change, avoiding silent tests of an outdated renderer.

Physical hardware testing is still needed for wiring, animation, network recovery,
night dimming and settings persistence. Firmware builds do not replace that testing.

The lifecycle follows `usermods/EXAMPLE`; effect registration follows `usermods/user_fx`.
Font sources/attributions are retained in `wled00/src/font/` (Tom Thumb and Console).
Weather pixel art is original. This implementation, tests and documentation are
AI-generated; source sections carry the repository's attribution markers.
