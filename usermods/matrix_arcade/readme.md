# Matrix Arcade

A separate ESP32 usermod providing five effects for video-call backgrounds:
**Arcade Pac-Man**, **Arcade Kong**, **Arcade Invaders**, **Arcade Mario Run**, and **Arcade Mario Bonus**. Select them from WLED's
normal Effects list. No weather settings, credentials, downloads or network access
are needed. Keep MatrixWeather installed to switch back to your weather clock.

Configure a full-panel segment: width 32, height 8 or 16, grouping 1, spacing 0,
no mirroring or transpose. Other matrices at least 16x8 also render with clipping.

| Effect | Sliders | Toggles / primary color |
| --- | --- | --- |
| Pac-Man | Speed, Ghosts (1-4), Spacing, Mouth opening | Reverse, Scenery / maze color |
| Kong | Speed, Barrels (1-4), Runner position, Jump height | Face left, Scenery / girder color |
| Mario Run | Speed, Pipe height, Pipe spacing, Jump height, Pipe variation | Reverse, Ground / ground color |
| Mario Bonus | Speed, Star rarity, Jump interval, Jump height | Face left, Ground / ground color |
| Invaders | Speed, Aliens (1-4), Spacing, Laser speed | Reverse, Scenery / alien color |

Pac-Man alternates a normal chase with blue frightened ghosts running away.
Characters enter and leave the edges as a parade. Pellets disappear as Pac-Man reaches them and reset for the next pass. Kong uses an upper girder and
ladder on 16-row panels; eight-row panels show the runner and barrels on one track.
Kong sways and alternates raised fists; the runner jumps when barrels approach. Invaders march with two to seven blank columns between sprites (Spacing slider); 16-row panels
add a cannon and laser. Mario Run scrolls a pipe course past an automatically jumping Mario, with coins above on tall panels. Mario Bonus bumps a question block, reveals a coin, and cycles mushroom/star rewards. Eight-row panels use a five-row Mario and a reward parade without an overhead block; pipe height is fixed at two pixels on those panels. These are decorative loops, not playable games.

Controls live on the main effect page as WLED sliders. Save each look in a preset
(including segment settings), and use a WLED playlist to rotate through scenes.
WLED's normal brightness, power, segment orientation and preset controls apply.

## Building

In the ignored local `platformio_override.ini`, preserve other modules:

```ini
[env:esp32dev]
custom_usermods = matrix_weather matrix_arcade
```

Run `npm ci`, `npm run build`, `npm test`, then `pio run -e esp32dev`.
ESP8266 and builds with 2D disabled are not supported. No changes to `platformio.ini`
are required. The supplied ESP32 image includes both weather and arcade usermods.

## Validation and attribution

`tools/matrix-arcade-test.cpp` exercises the actual scene renderer for 16/32-column widths, two heights
and slider extremes over two minutes of simulated time, checking that scenes move.
Compile it using C++17 and run from the repository root; it produces PPM previews
under `.pio`. Firmware compilation checks the WLED registration and slider API.
Physical-panel testing remains necessary for wiring and preferred animation speed.

Sprite artwork is an original low-resolution interpretation; no game ROMs or ripped
assets are included. Mario, Pac-Man, Donkey Kong and Space Invaders are references to their
respective classic games, with no affiliation implied. Registration follows
`usermods/user_fx`. This implementation and its documentation are AI-generated.


Invaders on 16-row panels uses straight-flying bullets with pixel collision, brief explosions, and aliens that stay destroyed until the next wave. Eight-row panels keep the formation-only layout.


## Canada Flag

Select **Canada Flag** in Effects. **Waving** off shows a static red/white flag
with a pixel maple leaf; turn it on for animated cloth movement and shading.
Sliders: Wind speed (0 freezes the wave), Wave height, Wavelength (higher values
produce more folds across the panel), and Fold shading. Reverse wind changes the
travel direction. Colors stay red and white; WLED brightness still applies.
Designed for 32x16 and scaled for other supported panel sizes, including 32x8.
Save static and waving versions as separate presets if desired.

Mario Run: coins disappear when Mario touches them and stay collected for the rest of that pipe's pass. Pipe variation is a new slider (0-31): 0 keeps all pipes at the Pipe height setting; larger values allow a wider range of shorter pipes. Each pipe keeps its height while scrolling. On eight-row panels variation allows one- and two-pixel pipes. New pipes bring new coins on tall panels.

