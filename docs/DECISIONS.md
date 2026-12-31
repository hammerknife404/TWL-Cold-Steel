# Decisions

**Last updated:** 2026-12-30  
**Baseline:** *The Living World* 1.4.3 (220 mods)

> **Session Note (2026-12-30):** Finalized the pack name as *The Living World: Cold Steel* (dropped "Iron" to avoid reference mixups with Iron's Spells and Apocrypha, and to match Immersive Engineering's literal steel progression). Replaced remaining `v3` references with *Cold Steel*. Noted that default configs will not stay default and each change's rationale will be documented as playtesting dictates.

> **Session Note (2026-12-29):** Finalized the Immersive Engineering workshop stack (cut Immersive Petroleum as too modern; promoted IE: Fix Pack and Almost Unified + AU: IE to Decided; added Immersive Engineer Decor&Controls&Tool Reforged), promoted Farmer's Delight + Engineer's Delight to Decided, and cut Ribbits and Magic Vibe Decorations for tone and JEI decluttering. WorldGen calls (Large Biomes, Serene Seasons, etc.) left open for later review.

| | Mods |
| ------ | ------ |
| Kept from 1.4.3 | 153 |
| Cut from 1.4.3 | 67 |
| Planned additions | 9 |
| **First build** | **162** |

**Status words:** *Decided* is settled. *Leaning* is likely but not final. *Proposed* is a suggestion nobody has agreed to yet.

---

## Direction

| Decision | Status | Why |
| ------ | ------ | ------ |
| Stay on Minecraft 1.21.1, NeoForge | Decided | Immersive Engineering has no newer port, and all our own mods already run here |
| Immersive Engineering is the only tech mod | Decided | One industrial lane instead of three |
| Drop Cataclysm, end at the Dreadlands | Decided | One finish line instead of two competing boss ladders |
| Keep Iron's Spells | Decided | Dread Patch requires it |
| Keep Roots Classic | Decided | Druidic feel. Its ritual stones stay useful, and its staff spells don't outclass Iron's |
| Keep Peaceful Hunger | Decided | A fixture in every pack |
| Better combat animations for players and mobs | Decided | Better Combat and Better Mob Combat Reimagined. Neither needs a resource pack |
| Fresh world, separate pack | Decided | Removing content mods from live worlds is risky |
| Large Biomes as the default world type | Leaning | Makes travel matter. Test several seeds first |
| Pack name: *The Living World: Cold Steel* | Decided *(Session 2026-12-30)* | Dropped "Iron" to avoid Apocrypha/Iron's Spells reference mixups; matches IE's literal steel progression and the cold Dreadlands endgame |

---

## Planned Additions (9)

| Mod | Status | Why |
| ------ | ------ | ------ |
| Immersive Engineering | Decided | The workshop |
| Immersive Posts | Decided | Cleaner power lines |
| Immersive Engineering: Fix Pack | Decided *(Session 2026-12-29)* | Fixes item duplication and loss. Matters most in multiplayer |
| Almost Unified | Decided *(Session 2026-12-29)* | IE and Ice and Fire both add silver |
| AU: Immersive Engineering | Decided *(Session 2026-12-29)* | Almost Unified needs it to cover IE |
| Immersive Engineer Decor&Controls&Tool Reforged | Decided *(Session 2026-12-29)* | Workshop decor plus extra dials, knobs, switches, buttons, and tools (bundles Engineer's Decor, Gauges and Switches, and Engineer's Tools) |
| Farmer's Delight | Decided *(Session 2026-12-29)* | Cooking and farming loop; fills the Homestead food gap alongside Peaceful Hunger |
| Engineer's Delight | Decided *(Session 2026-12-29)* | Links Farmer's Delight crops and food prep to IE machines (Garden Cloche, Crusher, Squeezer, Bottling Machine, Metal Press, Sawmill) |
| Default World Type | Leaning | Only needed if Large Biomes becomes the default |

---

## Cuts (67 across 12 Ordered Commit Groups)

Commit one cut group at a time starting from the 1.4.3 baseline, with a boot check after each group:

1. **Create** (6 mods) — Oversaturated; competes with a single industrial lane.
2. **Cataclysm & Spellbooks** (11 mods) — Removes competing endgame boss ladders and face-tank gear.
3. **High Tech** (7 mods) — Mekanism, Oritech, and futuristic tech break the grounded frontier ceiling.
4. **Early Flight** (3 mods) — Preserves geography and keeps raising a dragon from an egg as the late-game payoff.
5. **Logistics Duplicates** (6 mods) — Enforces "one job, one mod" (e.g., Tom's Simple Storage, Pipez).
6. **Workshop Shortcuts** (3 mods) — Protects Immersive Engineering's progression loop.
7. **Enchanted: Witchcraft** (3 mods) — Keeps magic split cleanly into two lanes: Iron's Spells and Roots Classic.
8. **Homestead Shortcuts & Dupes** (8 mods) — Protects the core Homestead loop.
9. **Dragon Meal Taming & Gear** (5 mods) — Raising a dragon from an egg is the stronger story.
10. **Resource-Pack Loaders** (10 mods) — Trims unnecessary client/loader overhead.
11. **Dead-Weight Libraries** (3 mods) — Removes orphaned dependencies from earlier cuts.
12. **Tone & Clutter** *(Session 2026-12-29)* (2 mods) — **Ribbits** (grittier tone; swamps already crowded) and **Magic Vibe Decorations** (expensive, unused decor; JEI clutter).

---

## Kept on Purpose

| Mod | Why |
| ------ | ------ |
| Pretty Pipes: Fluids | Compactness; IE's fluid pipes require a pump |
| Structure Compass | Exploration sanity (may get a harder recipe) |
| Neat | Friend/foe clarity on player undead summons |
| Easy Arcane | Allows Peaceful-mode players to craft ink |
| Hooked | Grounded mobility |
| Artifacts | Curios survivability heading into the Dreadlands without Cataclysm gear |

---

## Rejected

Don't add these back without a new reason.

| Mod | Why |
| ------ | ------ |
| Spawn Animations | Likely cause of summons re-emerging from the ground, and of health bars and spider eyes rendering before mobs. Iron's and Dread Patch already have their own rising effects |
| Sodium Dynamic Lights | Needs Sodium Options API, which Sodium 0.8 lists as incompatible |
| Immersive Geology, Immersive Railroading | Too heavy/expansive for this pack |
| Immersive Petroleum | Too modern for the low-tech frontier tone; keeping IE in the waterwheel, windmill, coke-oven, and treated-wood era *(Session 2026-12-29)* |

---

## Additions to Revisit

* **Pre-WorldGen Bucket (Lock Before First World):** Overworld terrain overhaul (*ReTerraForged: From the Ashes* frontrunner, *Tectonic v3*, *Lithosphere*), *Serene Seasons + GlitchCore*, *AstikorCarts Redux*, *Small Ships*, *Aquaculture 2*.
* **Mid-Save Safe Polish Bucket (Revisit Later):** *AmbientSounds + CreativeCore*, *LambDynamicLights*, *Exposure*, *Brewin' and Chewin'*, Construction Wand port, *Distant Horizons*, *Fresh Animations + EMF/ETF* (only after summons behave cleanly).

---

## Settings & Configs (*Proposed — Untested*)

> **Config Philosophy:** Default configs will not stay default. Configs will be rebuilt cleanly rather than inheriting v1 baggage, and the *why* for every specific change will be documented here as playtesting dictates.

| Category | Proposed Cold Steel Changes |
| ------ | ------ |
| **Fixes from v1** | Bind hotbar slot 5 (`key.keyboard.5`); set Peaceful Hunger server file to `"NORMAL"`; ship client configs as first-run defaults so updates don't overwrite player settings |
| **Revert to 1.0.0** | TrimsEffects `matchingEffectLevels` to `[0, 0, 1, 2]`; lower Ice and Fire dragon cave/roost chances (Fire `0.5/0.5`, Ice `0.5/0.3`, Lightning `0.3/0.3`) |
| **Gameplay & World** | Swap Raiser trim off saturation; Ice and Fire `dangerousDistanceLimit` to `~2000`; Hippogryph `flightStamina: true`; Sea serpent griefing `false`; Waystones `chunksBetweenWildWaystones` to `~40`, `transportPets` enabled, and portable waystone recipes removed; Supplementaries `naval_raid_chance` to `0.4` |
| **UI, Perf & Combat** | Structure Compass `locateAsync: true`; Neat `max_distance_without_line_of_sight` to `0` or `1` and disable HP%/armor/attributes; add Better Combat `fallback_compatibility.json` hammer rule for `troll_weapon_(column\|trunk)` |
| **Leave Alone** | Neutral dragons, Hang Glider durability progression, and 60-minute backups |

*Note: Immersive Engineering endgame tuning (Railgun `damage_modifier` 1.5x–1.75x / lower IF consumption, and Revolver AP/Silver bumps) remains an open proposal pending playtesting.*

---

## Repo Hygiene

* Start from *The Living World* 1.4.3 as-is, then commit one cut group at a time with a boot check after each.
* Rebuild configs cleanly rather than copying the v1 folder.
* Export only deliberate files.
* Pin released versions of custom mods from their own repositories.
* Update *Sodium*, *Sodium Extra*, *Iris*, *Reese's Sodium Options*, and *More Culling* in lockstep or not at all.

---

## Open Audits & To Test in Game

### Open Audits
* [ ] Audit Peaceful-mode progression beyond ink (hostile-mob drop bottlenecks in IE, Waystones, Roots Classic, Iron's Spells, and Sophisticated upgrades).
* [ ] Apply the "one job, one mod" test to **Phantom Storage** (document its rationale under *Kept on Purpose* or cut it).
* [ ] Audit the 28 kept libraries after Cut Group 11 for orphans.
* [ ] Skim remaining TrimsEffects trims beyond Raiser to ensure none bypass progression.
* [ ] Decide whether to promote the IE Railgun/Revolver balance proposals into the Settings table.

### To Test in Game
* [ ] Summons: raise undead and travel >25 blocks (one teleport is normal; re-emerging is not).
* [ ] Mobs popping in: retest with Entity Culling `tickCulling` set to `false`.
* [ ] Better Combat animations on Guard Villagers, the Dread, Ice and Fire weapons, IE tools/weapons, and troll weapons; check Guard FF Patch / No Summon Aggro with AoE spells and IE turrets.
* [ ] Neat's colors on player undead summons.
* [ ] Peaceful Hunger drain with server config set to `"NORMAL"`.
* [ ] Large Biomes (or terrain mod) on 3–4 seeds: check distance to nearest cold biome/Mausoleum, wild waystone spacing (~40 chunks), and dragon density at `dangerousDistanceLimit: 2000`.
* [ ] Verify neutral dragons against homestead mobs (Guard Villagers, iron golems, livestock).
* [ ] IE and Ice and Fire silver cross-recipe compatibility under Almost Unified.
* [ ] Loot and progression curve between first dragon and the Dreadlands.
* [ ] *(Session 2026-12-29)* **Immersive Engineer Decor&Controls&Tool Reforged:** smoke-test in a throwaway world and check its config for any utility machines (like the Small Lab Furnace or Electrical Furnace) or tools to disable so they don't undercut IE's progression.
* [ ] *(Session 2026-12-29)* **Farmer's Delight + Engineer's Delight:** verify wild crop generation, Rich Soil in IE Garden Cloches, and Peaceful Hunger food balance.