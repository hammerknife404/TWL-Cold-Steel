# Decisions

**Last updated:** 2027-01-02  
**Baseline:** *The Living World* 1.4.3 (222 mods)

> **How this is tracked:** this file holds what was decided and why. Git holds what changed and when: one commit per cut group or addition, with `modlist.txt` listing every jar and its checksum.

> **Session Note (2026-12-30, build start):** All 12 cut groups are done, each committed after a launch to the main menu. An Overworld test followed and came back clean apart from one JEI breeding entry. Counts below now come from the actual mod folder: the baseline was 222 mods rather than 220, and 64 were cut rather than 67.

> **Session Note (2026-12-30):** Finalized the pack name as *The Living World: Cold Steel* (dropped "Iron" to avoid reference mixups with Iron's Spells and Apocrypha, and to match Immersive Engineering's literal steel progression). Replaced remaining `v3` references with *Cold Steel*. Noted that default configs will not stay default and each change's rationale will be documented as playtesting dictates.

> **Session Note (2026-12-29):** Finalized the Immersive Engineering workshop stack (cut Immersive Petroleum as too modern; promoted IE: Fix Pack and Almost Unified + AU: IE to Decided; added Immersive Engineer Decor&Controls&Tool Reforged), promoted Farmer's Delight + Engineer's Delight to Decided, and cut Ribbits and Magic Vibe Decorations for tone and JEI decluttering. WorldGen calls (Large Biomes, Serene Seasons, etc.) left open for later review.

| | Mods |
| ------ | ------ |
| Kept from 1.4.3 | 158 |
| Cut from 1.4.3 | 64 |
| Planned additions | 8 decided, 1 leaning |
| **First build** | **166** (167 with Default World Type) |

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

**Progress (2027-01-02):** All 8 originally decided mods are in, plus IE: Pondered, Ponder and Flywheel. Boots to the main menu with 169 mods. A 4.5-minute superflat test on 2027-01-02 logged no crashes or new errors; nothing looked wrong on screen. A normal Overworld test the same day (Peaceful, about 2,100 finished chunks) also logged no crashes or new errors, and IE ores and Farmer's Delight wild crops generated. Tectonic and Lithostitched were added the same day (171 mods; 170 after Magnum Torch was cut).

| Added | Version | Source |
| ------ | ------ | ------ |
| Immersive Engineering | 12.4.2-194 | Modrinth |
| Immersive Posts | 4.3.1-16 | Modrinth |
| Almost Unified | 1.5.1 | Modrinth |
| AU: Immersive Engineering | 1.0.1 (beta) | Modrinth |
| Farmer's Delight | 1.3.5 | Modrinth |
| Engineer's Delight | 2.0.0 | Modrinth |
| Immersive Engineering: Fix Pack | 1.1.0 | CurseForge |
| Immersive Engineer Decor&Controls&Tool Reforged | 1.1.67 (reconstructed) | Local jar |
| Immersive Engineering: Pondered | 0.1.0 | Local jar (bundles Pondered Lib) |
| Ponder | 1.0.92+mc1.21.1 | Create Maven |
| Flywheel | 1.0.7 | Create Maven |

**Ponder stack (2027-01-02):** IE: Pondered needs Ponder, and Ponder needs Flywheel; Create is not needed. The 2027-01-01 launch failures were Ponder missing, not a version mismatch. All three jars have no `.index` metadata, so Prism won't update them: check [maven.createmod.net](https://maven.createmod.net) by hand. Boots alongside Sodium and Iris. The windmill and water wheel scenes opened in a superflat world without errors; no shaderpack was active.

**Kept (2027-01-02): Immersive Engineer Decor&Controls&Tool Reforged 1.1.67.** Was on hold over load time and memory; kept because the small additions are worth it. Installed as a local `-reconstructed` jar with no `.index` metadata, so Prism won't update it. Boots to the main menu with the Ponder stack in 38.9 s. Original trial launch on 2026-12-30, one run each way at the main menu: startup 25.6 s without it, 36.9 s with it; heap after cleanup about 690 MB without, 1,150 MB with. The jar is 90 MB. Its config only hides items from the creative tab, so removing machines such as the Small Electrical Furnace, Small Lab Furnace or Small Solar Panel would mean removing their recipes ourselves. Open upstream report: issue #93 (slow loading, high memory).

**Small machines stay enabled for now (2027-01-02).** From past playthroughs: they are convenient, but small solar does not replace the larger generators, since running the larger machines on it would take dozens of panels. Revisit only if play shows otherwise.

| Mod | Status | Why |
| ------ | ------ | ------ |
| Immersive Engineering | Decided | The workshop |
| Immersive Posts | Decided | Cleaner power lines |
| Immersive Engineering: Fix Pack | Decided *(Session 2026-12-29)* | Fixes item duplication and loss. Matters most in multiplayer |
| Almost Unified | Decided *(Session 2026-12-29)* | IE and Ice and Fire both add silver |
| AU: Immersive Engineering | Decided *(Session 2026-12-29)* | Almost Unified needs it to cover IE |
| Immersive Engineering: Pondered | Decided *(Session 2027-01-02)* | In-game animated guides for IE machines, wires and tools (hold W over an item) |
| Ponder, Flywheel | Decided *(Session 2027-01-02)* | Libraries required by IE: Pondered |
| Immersive Engineer Decor&Controls&Tool Reforged | Decided *(Session 2026-12-29)* | Workshop decor plus extra dials, knobs, switches, buttons, and tools (bundles Engineer's Decor, Gauges and Switches, and Engineer's Tools) |
| Farmer's Delight | Decided *(Session 2026-12-29)* | Cooking and farming loop; fills the Homestead food gap alongside Peaceful Hunger |
| Engineer's Delight | Decided *(Session 2026-12-29)* | Links Farmer's Delight crops and food prep to IE machines (Garden Cloche, Crusher, Squeezer, Bottling Machine, Metal Press, Sawmill) |
| Default World Type | Leaning | Only needed if Large Biomes becomes the default |

---

## Cuts (64 across 12 Commit Groups) — Done

Groups are numbered by plan, not by commit order.

| # | Group | Mods | Why |
| ------ | ------ | ------ | ------ |
| 1 | Create (7) | Create, Create Contraption Terminals, Create Jetpack, Northstar, Ice and Fire Create, Colorwheel, EMF Compat: Create | Oversaturated; competes with a single industrial lane |
| 2 | Cataclysm & Spellbooks (11) | L_Ender's Cataclysm, Cataclysm Compat, Cataclysm Fortresses, Cataclysm Tools, Cataclysm Weaponery, Cataclysm: Spellbooks, both Better Combat patches for it, Lionfish API, Ace's Spell Utils, AzureLib | Removes the competing boss ladder and face-tank gear |
| 3 | High Tech (7) | Oritech, Athena, Just Dire Things, JustDynaThings, Mining Gadgets, Building Gadgets 2, Charging Gadgets | Futuristic tech breaks the grounded frontier ceiling |
| 4 | Early Flight (3) | Immersive Aircraft, Immersive Machinery, Brooms | Preserves geography; keeps raising a dragon as the late-game payoff |
| 5 | Logistics Duplicates (6) | Tom's Simple Storage, Pipez, Tank Storage, Simple Magnets, Chunk Loaders, SuperMartijn642's Core Lib | One job, one mod |
| 6 | Workshop Shortcuts (3) | Iron Furnaces, Just Hammers, Multitool | Protects Immersive Engineering's progression |
| 7 | Enchanted: Witchcraft (3) | Enchanted, Modopedia, State Observer | Keeps magic to two lanes: Iron's Spells and Roots Classic |
| 8 | Homestead Shortcuts & Dupes (7) | Cherry Grove Starter House, Craftable Bases, Nether Wart Block, Deimos, Chorus Fruit Drops Nearby, Collective, Sit Datapack | Protects the core Homestead loop. bl4ck's Sit covers sitting |
| 9 | Dragon Meal Taming & Gear (3) | Dragon Meal Taming, Fortishields, Charm of Undying | Raising a dragon from an egg is the stronger story |
| 10 | Resource-Pack Loaders (9) | Entity Model Features, Entity Texture Features, EMF Compat (Core, Better Combat, Carry On, Iron's Spells, Supplementaries), CIT Resewn, Fusion | Unnecessary client overhead |
| 11 | Dead-Weight Libraries (3) | Lodestone, Konkrete, Potentials | No other mod in the pack used them |
| 12 | Tone & Clutter (2) | Ribbits, Magic Vibe Decorations | Grittier tone; JEI clutter |

**Later cut (2027-01-02): Magnum Torch.** IE already covers it: a powered Floodlight or Powered Lantern stops hostile mobs spawning within 32 blocks (read from the IE 12.4.2-194 code; `spawnPrevent` is on for both in the server config). Protection now has to be earned through the workshop and kept powered. Mob spawner blocks are not stopped. Puzzles Lib stays; six other mods need it. Not yet tested in game.

---

## Kept on Purpose

| Mod | Why |
| ------ | ------ |
| Pretty Pipes: Fluids | Compactness; IE's fluid pipes require a pump |
| Structure Compass | Exploration sanity (may get a harder recipe) |
| Neat | Friend/foe clarity on player undead summons |
| Easy Arcane | Allows Peaceful-mode players to craft ink |
| Phantom Storage | Rewards exploration: the charm starts with only the chest, and the tank, anchor, collector, saddle, gateway and bell each unlock through Nether, End or Allay advancements *(2027-01-02)* |
| Hooked | Grounded mobility |
| Artifacts | Curios survivability heading into the Dreadlands without Cataclysm gear |
| LibrarianLib | Looks unused, but Hooked requires it |
| Polytone | Kept over Fusion: the Ashen textures include Polytone files, and nothing left used Fusion |

Also reviewed during the cuts and kept, reasons still to be written down: Disenchanting Table (with MonoLib), Anvil Never Too Expensive, Potion Stacks, Global XP, Medieval Buildings, Craftable Saddles, Craftable Horse Armor. Craftable Name Tag is still in but hasn't been decided.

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

* **Pre-WorldGen Bucket (Lock Before First World):** Overworld terrain overhaul (*Tectonic* 3.0.28 chosen for now, 2027-01-02; climate scales set to 0.12, untested), *Serene Seasons + GlitchCore*, *AstikorCarts Redux*, *Small Ships*, *Aquaculture 2*.
  * **Terrain research (started 2026-12-30):** *Tectonic* kept for now (user decision, 2027-01-02) and installed with Lithostitched. The others below were not installed or tested.
    * *Tectonic* 3.0.28: mature, 1.21.1 officially supported, works with TerraBlender biome mods. Mountains can approach the build limit. Needs Lithostitched.
      * **Trial (2027-01-02, Tectonic 3.0.28 + Lithostitched 1.8.1, default settings, Normal difficulty, one seed):** no crashes or new errors over 6,407 finished chunks. Highest sampled ground y 257 of 320, against 194 in the vanilla-terrain `dev_3`. Snow-capped range within sight of spawn; one village spread down a steep slope. Ice dragon roost about 1,060 blocks out; nearest Mausoleum seen about 8,500 blocks out, though only part of the map was generated. `/locate biome minecraft:desert` found nothing and froze the server for 31 s. Distances may already be long enough without Large Biomes.
      * **Second trial (2027-01-02, new seed `8875875846595118538`, same default settings):** again no crashes or new errors, over 7,563 finished chunks. Hot, flat start: desert spawn, badlands and warm ocean; highest sampled ground y 177. `/locate` from about (-1420, -631) found no snowy plains or snowy beach in range, and the nearest frozen peaks were about 4,900 blocks away (about 5,800 from spawn). No Mausoleum in the generated chunks. Biome searches froze the server for 9 to 26 s each.
      * **Cause of the distances:** Tectonic's default `temperature_scale` and `vegetation_scale` are 0.06; vanilla uses 0.25 on the same noise, and lower means larger. Tectonic's climate zones are therefore about four times vanilla width, the same as Large Biomes. **Set both to 0.12 (user decision, 2027-01-02)**, about twice vanilla width, in `minecraft/config/tectonic.json`. Not yet tested; compare in a new world on the same seed.
    * *FreeTerraForged* 1.0.0 (new candidate): settleable river valleys, continent and biome scale settings. Much less proven, 2.0 planned.
    * *ReTerraForged: From the Ashes* 0.0.48: about two months old and changing quickly; current 1.21.1 build not confirmed.
    * *Lithosphere* 1.9: closed license, no public source, fewest documented settings.
    * Suggested, not agreed: drop vanilla Large Biomes, since Tectonic's default climate zones are already that wide.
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

**Tuned configs are in git (2027-01-02).** Only files changed on purpose are tracked: `tectonic.json`, `immersiveengineering-server.toml` and `almostunified/unification/materials.json`. To track another, add it to the allowlist in `.gitignore`.

**Applied (2027-01-02): one silver, and it is IE's.** `loot_unification` is `true` in `config/almostunified/unification/materials.json`, with IE ahead of Ice and Fire in `mod_priorities`. It covers every material Almost Unified handles, not only silver.

* Dragon roosts keep their look: silver piles are blocks and still generate. Broken piles and hoard chests should give IE nuggets and ingots instead of Ice and Fire's.
* Silver piles stay craftable, since the recipe takes any two silver nuggets. Piles, silver gear and dragon armor are not unified, so they stay Ice and Fire's.
* Known cost: one Scribe villager trade (level 2, 5 silver ingots for 1 emerald) is coded to take Ice and Fire's own ingot, so IE silver probably won't pay for it. Minor; could be fixed in Dread Patch.
* To undo it for chosen sources, list their loot tables in `ignored_loot_tables` (for example `iceandfire:blocks/silver_pile`).
* Configs are not tracked in git, so this file has to be included deliberately when exporting.

**Applied (2027-01-02): Immersive Engineering power and wires.** In `minecraft/config/immersiveengineering-server.toml`. Not yet tested in game.
* `dynamo_output` 3.0 → 6.0. It scales windmills and water wheels only. A full-sail windmill goes from about 36 to 71 IF/t in clear weather. Keeps the windmill era useful: steel in the arc furnace (about 512 IF/t) needs about 7 windmills instead of 14, and one windmill runs a turret's 64 IF/t idle draw. The diesel generator (4,096 IF/t) still wins easily.
* Wire `maxLength`: copper 16 → 24, electrum 16 → 32 (insulated versions match), HV 32 → 48, rope and steel cable 32 → 48. Longer spans for Tectonic's valleys. Transfer rates and losses unchanged.

**Guns stay at default (user decision, 2027-01-02).** Replaces the earlier proposal (railgun 1.5x–1.75x, AP and silver bumps). AP rounds (10) and the railgun (24 with steel rods) ignore armor, so they already need only about 50 and 21 hits for a 500-health elder dragon, and 30 and 13 for the Dread Queen (300 health, 20 armor, 12 toughness), before misses or healing. Silver does 15 against undead: better than AP on lightly armored Dread, worse on Dread Knights.

---

## Repo Hygiene

* Keep Ice and Fire at 2.2.3 or later but below 2.3: Dread Patch and Dragon Armor Enchants won't load outside that range.
* Never commit mod jars. Track `.index` metadata and `modlist.txt` (regenerate with `tools/modlist.sh`).
* Start from *The Living World* 1.4.3 as-is, then commit one cut group at a time with a boot check after each.
* Rebuild configs cleanly rather than copying the v1 folder.
* Export only deliberate files.
* Pin released versions of custom mods from their own repositories.
* Update *Sodium*, *Sodium Extra*, *Iris*, *Reese's Sodium Options*, and *More Culling* in lockstep or not at all.

---

## Open Audits & To Test in Game

### Open Audits
* [ ] Audit Peaceful-mode progression beyond ink (hostile-mob drop bottlenecks in IE, Waystones, Roots Classic, Iron's Spells, and Sophisticated upgrades).
* [x] *(2027-01-02)* Apply the "one job, one mod" test to **Phantom Storage**. Kept; see *Kept on Purpose*.
* [ ] Audit the remaining libraries for orphans after the cuts.
* [ ] Skim remaining TrimsEffects trims beyond Raiser to ensure none bypass progression.
* [x] *(2027-01-02)* IE Railgun/Revolver balance proposals: dropped, guns stay at default (see Settings).

* [ ] **Duplicate silver ore:** IE and Ice and Fire silver ore both generate in the Overworld (found 2027-01-02). Drops are now unified to IE (see Settings). Both ores still generate; turn one off only if silver feels too plentiful.

### Known Log Noise
* `Failed to resolve uniform inPaleGarden` / `endFlashFactor0`: Complementary shaders referring to features newer than 1.21.1.
* `Flywheel backend fell back from 'flywheel:indirect' to 'flywheel:off'`: appears whenever a shaderpack is turned on.
* `justenoughbreeding:breeding/iceandfire/lightning_dragon` fails to load because it names an egg item Ice and Fire doesn't have. Only that breeding entry in JEI is affected. Also present in 1.4.3.
* `Block-attached entity at invalid position` during Overworld generation: hanging decorations (paintings, item frames) that a structure couldn't place. Source structure not identified.
* `Error loading class` mixin warnings: compat hooks for mods that aren't installed.

### To Test in Game
* [x] *(2026-12-30)* Load a throwaway Overworld on the 158-mod set. About 2,750 chunks generated, no crash, no loot errors, one broken recipe (see Known Log Noise).
* [x] *(2027-01-02)* Generate new chunks in the Nether, the End, and the Dreadlands. 15-minute session in `Tectonic_dev_3` with Tectonic installed: about 1,400, 2,400 and 2,700 finished chunks. No crashes, new errors or lag warnings. Nether fortress, bastions and a fire dragon roost generated; four Dreadlands spires generated and one was reached. No End city in the generated chunks, so that is unchecked.
* [ ] Summons: raise undead and travel >25 blocks (one teleport is normal; re-emerging is not).
* [ ] Mobs popping in: retest with Entity Culling `tickCulling` set to `false`.
* [ ] Better Combat animations on Guard Villagers, the Dread, Ice and Fire weapons, IE tools/weapons, and troll weapons; check Guard FF Patch / No Summon Aggro with AoE spells and IE turrets.
* [ ] Neat's colors on player undead summons.
* [ ] Peaceful Hunger drain with server config set to `"NORMAL"`.
* [ ] Large Biomes (or terrain mod) on 3–4 seeds: check distance to nearest cold biome/Mausoleum, wild waystone spacing (~40 chunks), and dragon density at `dangerousDistanceLimit: 2000`.
* [ ] Verify neutral dragons against homestead mobs (Guard Villagers, iron golems, livestock).
* [ ] IE and Ice and Fire silver cross-recipe compatibility under Almost Unified. Ice and Fire's silver gear recipes accept any silver ingot or block (checked in the jar 2027-01-02); not yet crafted in game.
* [ ] Loot and progression curve between first dragon and the Dreadlands.
* [ ] IE power and wires: a windmill shows roughly 70 IF/t in clear weather, and the longer spans connect (copper 24, electrum 32, HV 48).
* [ ] Powered Lantern and Floodlight: no hostile spawns within 32 blocks at night while powered, and spawns return when power is cut.
* [ ] *(Session 2026-12-29)* **Immersive Engineer Decor&Controls&Tool Reforged:** smoke-test in a throwaway world. Small machines stay enabled for now (see Planned Additions).
* [ ] *(Session 2026-12-29)* **Farmer's Delight + Engineer's Delight:** wild crops generate, and cabbage grows on Rich Soil in an IE Garden Cloche (both confirmed 2027-01-02). Still to do: Peaceful Hunger food balance.
* [ ] *(Session 2027-01-02)* **IE: Pondered + Flywheel:** windmill, water wheel and fluid pump scenes opened without errors on 2027-01-02, all with shaders off. Flywheel switches itself off while a shaderpack is active. Shaders ran for about 45 seconds without a crash; still to do: open Ponder scenes with shaders on.
* [x] *(2027-01-02)* **Unified silver:** both silver ores gave IE raw silver, silver piles gave IE nuggets, and ice dragon roost chests held IE nuggets, with no Ice and Fire nuggets or ingots found. Roost piles still generate. Silk Touch on a pile not seen in the test.
