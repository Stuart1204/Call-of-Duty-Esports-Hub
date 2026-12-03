# Call of Duty Esports Hub

**A four-scene Call of Duty roster lab — CDL, Challengers, Warzone and CODM.**

Build rosters, compare players, make tier lists, browse S-tier trophy cabinets and create your own teams. No build step, no framework, no API keys.

![Rostermania roster board](preview.png)

![S-tier trophy cabinet](preview-trophy.png)

---

## Live site

**Live site:** **https://stuart1204.github.io/Call-of-Duty-Esports-Hub/**

You can also run it locally:

```bash
git clone https://github.com/Stuart1204/Call-of-Duty-Esports-Hub.git
cd Call-of-Duty-Esports-Hub
python3 -m http.server 8000
# open http://localhost:8000
```

Everything is local — fonts, logos, player photos and the PNG share-card exporter.

---

## What's inside

| Tab | Teams | Roster slots | Player market | Notes |
|---|---|---|---|---|
| **CDL** | 12 | 48 starters | 0 CDL FAs + 152 CDC market | Official 2027 rosters, staff, real 2027 Breaking Point stats |
| **Challengers** | 28 | 112 | 44 | Cup 2 top teams, Cup 1 winners, Monster Invitational teams and notable orgs |
| **Warzone** | 29 | 3v3 | 152 | The Warzone Rostermania fantasy-draft universe |
| **CODM** | 16 | 5v5 + bench | — | Every team qualified for the 2026 World Championship |

### CDL
- 12 franchises, all 48 starters and coaching staff.
- Real **2027 MW4 Breaking Point** stats on hover and in the player drawer.
- **Update photo / Reset photo** on every player.
- **Player market** only includes players who have competed in MW4 2027:
  - 0 CDL free agents have a 2027 sample.
  - The 152 Challengers players who competed in Cup 1/Cup 2 are available through the **Include Challengers players** toggle.
  - Veterans such as Attach, Enable, Octane and Clayster remain archived in the data but are removed from the market.

### Challengers
- Refreshed to the **Cup 2** top teams from every region:
  - NA: OMiT Brooklyn, Gentle Pink, Huntsmen, Gentle Green, Torn Esports, SGP Syndicate, Telluride Bush, Stallions Black, Telluride Bush B
  - EU: Project 7, Project 7 EU, The Pit, Rauzan Esport, BTD Esports, BBL Bandits
  - AP: Mindfreak.Black, Mindfreak, Unity Visual AP, i2
  - LA: Origin, Unity Visual, Gigiz, Team zNxcho
  - ME: Riyadh Falcons Academy, ZERO, Reapers, 67a6e7 najdd
- Kept the notable orgs: **FC Stallions, OMiT, Telluride Bush, Torn Esports, Huntsmen, Project 7, The Pit and Riyadh Falcons Academy**.
- **Gentle Green and Gentle Pink** are the official Gentle Mates academy teams (formerly OrglessWIN and FriesInTheBag), with coaches Xotic and Denza.
- **Minor 1 / Kickoff Classic qualifiers** are all present: Gentle Green, Gentle Pink, OMiT Brooklyn and Huntsmen.
- **SGP Syndicate** added with its Cup 2 squad: Encourage, Vivid, Deceptixns and Servyr.
- 44 Challengers free agents, including displaced Cup 2 players and the Open bracket pool.
- No stats for Challengers, matching the circuit’s public data.

### Warzone
- The exact 29 orgs and 152-player market from Warzone Rostermania.
- Starts as a fantasy draft: every team is `0/3` and all players are in the market.
- There is no official persisted signed-roster snapshot in the source.

### CODM
- All 16 teams qualified for the **2026 Call of Duty Mobile World Championship**.
- 5 starters plus bench, no free agents.
- Team logos, rosters and S-tier trophy cabinets.
- **World Champions panel** listing the canonical 2022–2025 title rosters.
- **Real names** — players show their verified English/pinyin name, and Chinese players also show their Chinese characters (for example 阮弘宇 · Ruan Hongyu). Characters are only shown when confirmed by a public source.
- CODM rings are limited to the official champion rosters only — no internet-derived rings for other players.

#### CODM World Champions
| Year | Team | Roster | Sub |
|---|---|---|---|
| 2025 | Qing Jiu Club | Ouling, MaoQi, Curly, Dchen, Cloud | Zero |
| 2024 | Elevate | Yop1, Peejay, Susanoo, kLo, KenDy | — |
| 2023 | Wolves | Zai, Pegg, XQing, Nian, King | — |
| 2022 | Tribe Gaming | Jezz, BoLu, Tectonic, Vague, Marshy | — |

---

## Features

- **Roster board** with team crests, starter slots, bench/sub slots and CDL staff.
- **Player market** with search, country filter, A–Z/rating/country sort, click-to-place and drag-and-drop.
- **Breaking Point stat cards** — BP Rating, K/D, Slayer Rating, S&D K/D, Hardpoint K/D, Hijack K/D, maps, kills, deaths, damage/10M and opening-duel %, for the 2027 MW4 season only.
- **S-tier trophy cabinet** — split into:
  - **World championship rings**
  - **Major championships**
  - **Season MVPs**
- **Tier lists** — S/A/B/C/D for players or teams, auto-seed, drag-to-rank, saved automatically.
- **Head-to-head** — players or teams, with a stat radar for CDL.
- **Custom teams** — name, tag, region, colour, uploaded crest and 3–6 starter slots.
- **Custom players** — add anywhere, with photo upload.
- **Photo updates** — every existing player can have a new photo; images are resized to 500px and stored in the browser.
- **Real names** — the player drawer, hover card and champions panel show verified real names across all four circuits. Chinese CODM players show Chinese characters plus English pinyin where confirmed.
- **Pull buttons** — a header Pull button and four per-esport Pull buttons in **Intel → Data Sync**. They are intentionally paused while source rate limits clear; no pull is fired until the cooldown is done.
- **Share** — copy roster text, export/import JSON, or download a generated PNG share card.
- **Light/dark theme**, responsive layout, keyboard support and localStorage persistence.

All edits, custom teams, custom players, tier lists, photo overrides and theme are stored locally in the browser. Use the gear icon to export/import or reset.

---

## Data sources

- **CDL 2027 rosters, staff, history and accolades** — [COD Esports Wiki](https://cod-esports.fandom.com/) (CC BY-SA 3.0).
- **Challengers Cup 1/Cup 2 results, rosters and logos** — [Liquipedia Call of Duty](https://liquipedia.net/callofduty) (CC BY-SA).
- **CODM World Championship qualifiers and rosters** — Liquipedia.
- **CDL, Challengers and Warzone real names** — player infoboxes on the [COD Esports Wiki](https://cod-esports.fandom.com/) (CC BY-SA 3.0), matched by handle and country.
- **CODM real names** — Baidu Baike, Wolves Esports and Q9 official roster announcements, Tencent CODM coverage and media reports, plus Liquipedia romanisations.
- **Player stats** — [Breaking Point](https://breakingpoint.gg/stats), via its public aggregated player-stats endpoint.
- **Accolades** — COD Esports Wiki tournament-result and award tables. Only S-tier events are shown: world championships, S-tier majors and season MVPs. Online-only cash cups and A-tier Challengers events are excluded. CODM rings use the canonical champion rosters above, not internet-derived team results.
- **Warzone orgs and player market** — [Warzone Rostermania](https://www.warzonerostermania.com/).
- **Intel** — curated from Breaking Point reporting and Liquipedia results.

### Accuracy notes
- Stats are the **2027 MW4 season only** (minimum 5 maps). No 2026/2025 fallback samples are used.
- **Vik** is listed as **zVik** on Breaking Point; his card shows the alias.
- CDL major counts track first-place finishes at S-tier events; online-only GameBattles/cash cups are filtered out.
- The 2027 season is in progress; this is a snapshot from **December 2, 2026**.
- Real names are shown only when confirmed by a public source. Where Chinese characters could not be verified, the player keeps their English/pinyin name only.
- Team names, logos and player likenesses belong to their respective owners. This is a non-commercial fan project, not affiliated with Activision, the CDL, Breaking Point or any team.

---

## Stack

- Static HTML, CSS and vanilla JavaScript.
- Data in `data.json` (canonical) and `data.js` (generated browser copy).
- Self-hosted fonts, local images and `html2canvas` for share cards.
- No server, database or build step.

### File map

```
.
├── index.html              # app shell, tabs, views, modals
├── styles.css              # design system, themes, responsive
├── app.js                  # roster builder, tiers, H2H, trophies, uploads
├── data.json               # canonical data — edit this
├── data.js                 # generated browser copy (do not edit by hand)
├── publish.sh              # regenerate data.js, commit and push to the live site
├── fonts-local.css         # self-hosted fonts
├── assets/
│   ├── logos/cdl|challengers|mobile|warzone/
│   ├── players/
│   ├── fonts/
│   ├── favicon.svg
│   └── html2canvas.min.js
├── preview.png
├── preview-trophy.png
├── preview-challengers.png
└── README.md
```

### Publishing your own changes

The live site is GitHub Pages built from this repo, so **only someone with push access (you) can publish changes globally**. Edits made in the browser (drag-and-drop, custom teams, photo uploads) stay in your own browser's localStorage and are never seen by other visitors.

To make a change live for everyone:

1. Edit `data.json` in any editor — rosters live in `teams.<id>.roster` (starters) and `teams.<id>.bench`, players in `players`.
2. Run the publish script:

```bash
./publish.sh "One Coin: Eiji in, Freezy & Marvel to bench"
```

It regenerates `data.js` from `data.json`, commits all changes (data, logos, docs) and pushes. GitHub Pages rebuilds in about 30 seconds at https://stuart1204.github.io/Call-of-Duty-Esports-Hub/.

If you only want to regenerate `data.js` without publishing:

```bash
python3 - <<'PY'
import json
d=json.load(open('data.json'))
with open('data.js','w') as f:
    f.write('window.ROSTERMANIA_DATA = ')
    json.dump(d,f,ensure_ascii=False,separators=(',',':'))
    f.write(';\n')
PY
```

---

## Credits

- Concept: Rostermania.com (CDL) and Warzone Rostermania.
- Data: COD Esports Wiki contributors, Liquipedia contributors, Breaking Point.
- Built for the Call of Duty community.