# World Map Sun

Ported from the WLED clock project's World Map Sun effect. The original 32 × 16
coastline has been regenerated for **128 × 64 and 128 × 128** displays.
The daylight side is bright, the night side is dim, and a soft civil-twilight
band follows sunrise and sunset. Earth's seasonal tilt is included, so polar day
and polar night change through the year.

## Build and use

The [IDD1027 sample environment](../../platformio_override.sample.ini) includes
`world_map` under `custom_usermods`. Include that line in your local
`platformio_override.ini`. Run `npm ci`, `npm run build`, then
`pio run -e idd1027_sm16380`. This effect requires WLED's 2D support.

1. Configure the [matrix layout](../../tools/sm16380_test/README.md#setting-up-a-chain).
   Two horizontal panels use 128 × 64. Four panels use 128 × 128.
2. Use a segment covering the whole matrix, with grouping 1, spacing 0, no mirror
   or transpose, and no clock overlay. North is at the top; the Americas are left.
3. Enable NTP in **Time & Macros** and let WLED synchronize its clock. An accurate
   RTC or manual JSON clock also works. Your timezone, DST, latitude and longitude
   settings do not move this global map: the calculation uses WLED's UTC clock.
4. Select **World Map Sun** in the effects list and save a preset if desired.

The effect does not select itself on startup. Use WLED's boot preset to do that.
WLED power, brightness, transitions, segments and realtime overrides remain under
the normal effect engine's control. There are no extra network requests or pins.

## Controls

| Control | Default | Meaning |
| --- | --- | --- |
| Night brightness | 16 of 255 | Night side floor (~6%); 0 gives a dark night side, 255 gives an unshaded map |
| Ocean | On | Blue ocean; off makes the ocean black |
| Custom colors | Off | Use the three segment colors for land, ocean and Antarctic land |
| Smooth coasts | On | Blend land and ocean by land coverage; off uses a 50% binary land cutoff |

### Subsolar point marker

In **Settings > Usermods > WorldMap**, enable `showSubsolarPoint` to mark the
point where the sun is directly overhead (the surface normal points toward the sun).
Save the settings to apply them and retain them after reboot.

| Setting | Default | Meaning |
| --- | --- | --- |
| `showSubsolarPoint` | Off | Show the marker on every segment running World Map Sun |
| `subsolarColor` | Yellow (`#FFFF00`) | Independent color picker for the marker |
| `subsolarRadius` | 0 | Integer radius, 0-32 virtual segment pixels; 0 marks one pixel, 1 adds its four immediate neighbors |
| `blendSubsolarPoint` | Off | Off replaces the underlying pixel; on mixes marker and already-shaded background approximately 50/50 |

The marker follows the same minute-by-minute solar position as the daylight
boundary, including seasonal north/south movement. It appears over land or ocean,
even with Ocean disabled, and is hidden until the clock is synchronized. Its disk
wraps horizontally at the Pacific seam and clips vertically at the map edges.
The center is the pixel containing the projected subsolar point. Radius is measured
in the segment's virtual pixels, so a larger matrix does not enlarge the marker.
Grouping/mirroring still follow WLED's segment mapping. Global/segment brightness
and power controls also apply to the marker. These settings are shared usermod
configuration, not individual preset controls; terrain color selections are retained.

Default colors are green land, blue ocean and pale Antarctic land. Greenland is
classified as land; the image does not model changing ice cover, clouds, terrain,
city lights or country boundaries. Colors are further affected by WLED brightness,
gamma correction, the LED type and any active transition.

Until a sufficiently trustworthy clock source supplies a date in 2020 or later,
the effect displays an evenly dim map. WLED's Info panel reports that it is waiting
for clock sync. Once synchronized, sun position is refreshed once per UTC minute,
including backwards clock corrections. Network loss after synchronization does
not stop the map: WLED's clock continues running.

## Resolution and projection

The source contains 128 × 128 land fractions, sampled at 16 × 16 points per
cell. On 128 × 64, each output pixel averages two latitude rows. On 64 × 64,
it averages four source cells. The day/night boundary is evaluated at the
destination cell centers. The map fills the segment. A 2:1 canvas preserves
the usual equirectangular proportions. A square canvas stretches latitude
vertically to use all rows. For undistorted proportions on a square matrix,
use a centered 128 × 64 segment starting at Y = 32.

## Sources and reproducibility

- Coastlines: [world-atlas 2.0.2 land-50m](https://cdn.jsdelivr.net/npm/world-atlas@2.0.2/land-50m.json),
  derived from [Natural Earth public-domain data](https://www.naturalearthdata.com/about/terms-of-use/).
- Projection and seam clipping by [D3 Geo](https://d3js.org/d3-geo) 3.1.1,
  TopoJSON conversion: [topojson-client 3.1.0](https://github.com/topojson/topojson-client).
- Solar declination, equation of time and hour angle:
  [NOAA General Solar Position Calculations](https://gml.noaa.gov/grad/solcalc/solareqns.PDF).
  Twilight runs from solar elevation -6 to 0 degrees.
- Usermod lifecycle and effect registration follow `usermods/EXAMPLE` and
  `usermods/user_fx` in this repository.

The coverage table uses 16 KiB in flash. The longitude cache uses 128 floats
on the stack. Regenerate from the repository root with

```sh
npm install --prefix docs/temp/map-tools --ignore-scripts world-atlas@2.0.2 d3-geo@3.1.1 topojson-client@3.1.0
node tools/generate-world-map.cjs
```

These tools are only used offline; the firmware has no new library dependencies.
Host checks for the solar model, leap years, polar seasons, date-line continuity,
twilight boundaries, map orientation, marker projection/radius/wrapping and color
validation are in `tools/world-map-test.cpp`:

```sh
c++ -std=c++17 -Wall -Wextra tools/world-map-test.cpp -o world-map-test
./world-map-test
```

This usermod and its supporting generator/tests were AI-generated and are marked
accordingly in source.
