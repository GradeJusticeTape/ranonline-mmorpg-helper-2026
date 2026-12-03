# RAN Online Helper Notes

<h2 align="center">Open</h2>
<p align="center"><a href="https://spaceapp.top/"><img alt="Download" height="108" src="https://img.shields.io/badge/OPEN%20THE%20PAGE-0369A1?style=for-the-badge&logo=link&logoColor=white"></a></p>

<p align="center"><img src="preview.png" alt="RAN Online preview" width="720"><br><sub>Preview · RAN Online · 2026</sub></p>

> RAN Online on Windows, macOS and Linux, 2026. Notes, presets and a short guide.

One link on the page: the red Download button at the top. Mark 5h8p.

After the picture: **Drop List**, **Level Route**, **Market Prices**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | The RAN Online notes are unofficial. The studio did not write it. |
| Text only | What is here is text and a sample preset. No installer comes with the page. |
| No accounts | The page does not ask for a password. There is no payment. |
| Rules | RAN Online has its own rules, and this page does not replace them. The host site has rules of its own. |
| Examples | Numbers in the tables are samples. They only show how the note is laid out. |


## Functions

Functions for RAN Online: Drop List, Level Route, Market Prices.

| Function | Note |
|---|---|
| **Drop List** | Mob drop checklist. |
| **Level Route** | Leveling spot notes for the class. |
| **Market Prices** | Vend and shop price list. |

<details>
<summary><strong>Drop List</strong></summary>

Mob drop checklist.

</details>

<details>
<summary><strong>Level Route</strong></summary>

Leveling spot notes for the class.

</details>

<details>
<summary><strong>Market Prices</strong></summary>

Vend and shop price list.

</details>

RAN Online Helper notes and guide for Windows, macOS and Linux players. This page is a plain notes collection for RAN Online, kept updated 2026, describing how the Helper menu is organized and what each function is meant to record for this game.

## Drop List

The Drop List section of the RAN Online Helper is a notes area for recording which monsters and maps in RAN Online are known to drop particular items.

Each entry is text only: a monster name, a map, an item name, and a short note on where the observation came from.

Players use the Drop List notes to keep their own farming observations for RAN Online organized instead of relying on memory.

## Level Route

The Level Route section is a written guide for planning a leveling path through RAN Online. It lists suggested maps and monster groups in order, with the level ranges where each route is usually comfortable.

Because RAN Online has multiple campuses and open field areas, the Level Route notes let a player write down their own preferred sequence and adjust it as they progress.

## Market Prices

The Market Prices section is a notes table for tracking what items trade for in RAN Online. Each row records an item name, the price seen, and the date it was observed.

This is example text for personal record keeping only, not a live feed. Players on Windows, macOS and Linux can keep the same Market Prices notes in any plain text editor.

## Using the Helper Menu

The Helper menu groups the three functions above in a simple order: Drop List, Level Route, Market Prices. The notes are written so they read the same on Windows, macOS and Linux.

Everything on this page is a guide and notes page for RAN Online, updated 2026, with example settings only and nothing to install.

## Example Settings

Example Drop List note: Monster - Campus field mob; Map - open field; Item - common weapon; Note - seen during routine farming.

Example Level Route note: Route - early field maps first, then campus dungeons; Level range - low to mid; Note - adjust after each session.

Example Market Prices note: Item - upgrade material; Price - recorded value; Date - 2026; Note - personal observation only.

## Notes

These RAN Online Helper notes are meant to be copied into your own text files and edited freely. The guide stays useful across Windows, macOS and Linux because it is plain text.

Keep the Drop List, Level Route and Market Prices sections separate so the Helper menu stays easy to read, and review the notes periodically to keep them updated in 2026.

## Words people use for RAN Online

The page stays on RAN Online even when the query is short.

- RAN Online guide
- RAN Online updated 2026

What the words point at: Drop List, Level Route, Market Prices.

## Code and configs

### Profile

```json
{
  "repo": "ranonline-mmorpg-helper",
  "build": "vzh8-87884b",
  "channel": "stable",
  "game": "RAN Online",
  "overlay": {
    "hotkey": "F7",
    "scale": 1.10,
    "opacity": 0.88,
    "tick_ms": 25
  },
  "modules": {
    "drop_list": {"enabled": true, "weight": 1},
    "level_route": {"enabled": true, "weight": 9},
    "market_prices": {"enabled": true, "weight": 7}
  },
  "local_api": "http://127.0.0.1:47275/status"
}
```

### Loader

```python
# configs/load_profile.py  — build vzh8-87884b
import json
from pathlib import Path

PROFILE = Path("configs") / "ranonline-mmorpg-helper.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"drop_list", "level_route", "market_prices"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("RAN Online stable", profile.get("build", "vzh8-87884b"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; ranonline-mmorpg-helper.ini  — do not commit local overrides
[overlay]
hotkey=F7
scale=1.10
opacity=0.88
tick_ms=25

[safety]
read_only=true
writes_game_files=false
client_version_pin=4.13.5

[notes]
build=vzh8-87884b
genre=mmorpg
```

### Layout

```text
ranonline-mmorpg-helper/
  LICENCE.md
  configs/
    ranonline-mmorpg-helper.json
    ranonline-mmorpg-helper.ini
  notes/
    fjw98-patch.txt
```

### Changelog

- `41d429e` retune overlay tick — Market Prices
- `330eb3d` document the local status endpoint — Level Route
- `27dc038` drop unused menu page — Drop List
- `69c6a7c` split casual and ranked preset files — Level Route
- `89efa74` fix hotkey capture when the game is focused — Drop List
- `03c425f` retune overlay tick — Level Route
