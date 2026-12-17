# MineTide Map 3 (`reactor` / 熔核深井) v2 Overhaul Plan

- **Server Root**: `E:\MC\HMCL\MineTide-Server` (`@hmcl/MineTide-Server`)
- **Collab Thread**: `project:minetide` / `reactor-v2-20261217`

## Waves Checklist
- [x] **Wave 1** (`2026-12-16 11:51`): Compiler horizontal Copper Grate Floor-Switchyard interlock primitive (`schema.py`, `voxel.py`, `datagen.py`), `validator.py` + `verify_all_maps.py` upgrades (open central eye-level sightline `>= 55%`, rugged slag micro-terrain cover recognition, zero periodic `tellraw` broadcast check), full rewrite & compilation of `dev_tools/build_map3_reactor.py` (`219` slices, `max_headroom=11`, `min_ore_solid_faces=5`, `cover=50.95%`, exact 180° symmetry `77/96` out/back, 5 dynamic gates = 32 policies, 11 hazard functions, 0 chat spam), synced `build_editor_and_tutorial.py`, and `verify_all_maps.py` 100% PASSED.
- [x] **Wave 2** (`2026-12-17 02:26`): Paper 1.21.4 quiet live smoke test (`-Xms1G -Xmx2G`) **34/34 PASSED** (`Done (16.558s)`, `0 ERROR/Exception`), verified lobby button `(46, 140..141, 34)`, `#active=3` build/ores/flow-field, cross-floor Copper Grate Floor-Switchyard interlocks (`g0`/`g1`/`g4`), thermal updrafts `(76, 68, 48)`, 2nd-floor manual blowdown valve (`#cycle` -> `400..440`, `#valve_cd` -> `460..500`, lamp off), Meltdown Surge `magma_block` transform/restore & 0 chat spam, restored `#choice=99 / #active=1 / #phase=0`, safe `stop` (`exit_code=0`, `0` residual `java.exe`), posted `REACTOR_V2_ALL_DONE` (collab_board seq `186`), and marked schedule completed.
