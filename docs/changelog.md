# Changelog

Newest first. Dates are the working dates of the session in which each change was made.

## 2026-12-19 - PrusaSlicer 3.0.0-beta1, Prusa FFF 1.0.31

* **PrusaSlicer 3 bundle 1.0.18** for PrusaSlicer 3.0.0-beta1, regenerated from Prusa FFF 1.0.31 (1.0.29-1.0.31 need beta1). The layer-height lists now use `any_tool(...)` conditions; the build script handles both layouts. Tool change from 1.0.30 (Prusa's priming fix, #53), with our TPU soak kept and our priming patch removed.
* **Fixed: the 2-loop skirt was missing in 1.0.16 and 1.0.17** (a comment placed on the same line disabled it in the build script).
* Filament names: the bundle no longer adds `@INDXMIX` to the base filament name. PrusaSlicer 3 beta1 builds the shown name from the base and variant names, so the suffix appeared two or three times (`Prusament PLA @INDXMIX@INDXMIX HF0.4@INDXMIX 0.4`).
* PS3 printer `Prusa CORE One INDX 8T (custom)`: tool change from Prusa FFF 1.0.31, TPU soak kept, priming patch removed.

## 2026-12-19 - Prusa FFF 2.5.20: Prusa fixes cold priming

* **PS2 INDX printers:** Prusa's 2.5.20 tool change runs the full tool change (heat, purge, wipe) also while priming (`{if layer_num >= 0 or (has_single_extruder_multi_material_priming and previous_extruder >= 0)}`), which fixes prusa3d/PrusaSlicer-settings-prusa-fff#53. Our own fix (M104/M109 in the `else` branch) is removed. Prusa still advises not to use "Prime all printing extruders" on the INDX (the firmware does not handle the `M1` pause) and plans to remove the option for the INDX.
* PrusaSlicer 3: Prusa FFF 1.0.29 needs PrusaSlicer 3.0.0-beta1, so the bundle stays on 1.0.28 (1.0.17) for alpha 15.

## 2026-12-15 - Prusa FFF 1.0.28 / 2.5.19, macOS

* **PrusaSlicer 3 bundle 1.0.17**, regenerated from Prusa FFF 1.0.28 ("Updated start g-code/toolchange gcode for INDX. Removed deprecated keys."): the restart extra after a tool change is now kept in its own variable (`e_restart_extra`) instead of being added to `e_retracted`, in the start and tool-change G-code. 1.0.28 removed the print-level `max_volumetric_speed`, so the *0.20mm White / CF / TPU* presets for the 0.4 standard nozzle no longer carry their own cap (12 / 8 / 3.5 mm3/s); the filament caps apply (T6 filaments: White PETG 11, TPU 2). Also in 1.0.27-1.0.28: Würth and 3DXTECH PEEK/PEKK filaments, tool-change retraction values for several Prusa filaments, 0.6 / 0.8 restart extra doubled, 0.10mm Fine support contact 0.20.
* **PS3 printer `Prusa CORE One INDX 8T (custom)`** and the **four PS2 INDX printers**: same `e_restart_extra` change (from Prusa's PS2 profiles 2.5.19), with our TPU soak, priming heat and `M109 R` kept. OrcaSlicer unchanged.
* **`install.sh`** for macOS / Linux, next to `install.ps1`.

## 2026-11-30 - Prusa FFF 1.0.26 / 2.5.17, PrusaSlicer 3 alpha 15

* **PrusaSlicer 3 bundle 1.0.16**, regenerated from Prusa FFF 1.0.26. For the INDX: 0.4 nozzle retract 0.7 -> 0.8 mm (T1-T6), 0.6 deretract 25 -> 30 mm/s, support / raft first layer density 80 -> 90 %, `retract_lift_below` 359 -> 269 mm, PET fan max 60 -> 65 %, PLA / PET travel lift 0.8 / 1 mm, Prusament PC Blend / ASA values for 0.25 and 0.6, PC Blend CF allowed on the INDX. 1.0.26 also adds the CORE One L INDX; its tool and print presets are the same as the CORE One INDX apart from travel speed (500 vs 350 mm/s), so nothing to port. The build script now also accepts `printer.model == "COREONE_INDX"` (1.0.26 uses it instead of `printer.base_model`).
* **Tool change (PS3 printer `Prusa CORE One INDX 8T (custom)` and the bundle):** Prusa's 1.0.26 tool change (`retract_length_toolchange > 0` instead of `!is_nil(...)`), with our TPU soak and priming heat kept.
* **Start G-code `M109 R{probe_temp}`** (from Prusa's PrusaSlicer 2.x profiles 2.5.17: wait for the probe temperature also when the nozzle has to cool down) in the four PS2 printers, the four Orca machines and the PS3 bundle. Prusa's PS3 1.0.26 still has `M109 S`.
* PrusaSlicer 3.0.0-alpha15 runs with the bundle and the user presets; the alpha 14 start-up crash (`HwConfig.cpp:282 suggest_name`, tool == nullptr) did not appear in the first run.

## 2026-11-27 - Rainbow TPU 95A

* **Rainbow TPU 95A @ Std0.4 - T6** (PS2, PS3, Orca): a noname AliExpress TPU 95A (seller: 190-230 C, 30-60 mm/s, bed room temperature-40 C; label 190-235 C, bed 0-80 C, density 1.25). Copy of the Ultrafuse TPU-95A T6 profile (cooling, 1.5 mm retract, PA 0, reduced E current) with 220 C / 225 C first layer, bed 40 C, flow 1.00 (Ultrafuse uses 1.06 from its flow test) and cap 2 mm3/s. Starting values, not tested.

## 2026-11-22 - PLA bed 60 C

* **All PLA profiles: bed 60 C** (first layer and other layers). Was 55 C on the GeeeTech PLAs (Matte Grey, TriColor Silk, Water Blue, Black CF) and 50 C on the Prusament PLA ColorMix / Galaxy / Orange profiles; PS2, PS3 and Orca. The Prusament and Sunlu PLA profiles were already at 60 C; the GECO profiles stay at 0 (cold plate).

* **Prusament PLA Marble Grey @ HF0.4** (PS2, PS3, Orca): Prusament PLA with extrusion multiplier / flow ratio 0.99, from an OrcaSlicer flow test Pass 2 at 0.25 mm layers (-1 % smoothest, -3 % and below with gaps). The first-layer over-extrusion seen with 0.25mm Draft is a Z offset issue, not flow.

* **Prusament PLA ColorMix (7), Galaxy (5) and Prusa Orange now inherit everything from Prusament PLA @ HF0.4**: 225 C / 230 C first layer instead of 215 / 215 (the middle of the OpenPrintTag 205-225 range), vendor Prusa Polymers. Only colour and the OpenPrintTag note are their own. PS3: the presets hold only those two values, so they follow bundle updates; PS2: the parent values are written into the files (PS2 user presets store every value) and `inherits` now points to Prusament PLA.

## 2026-11-20 - Prusa FFF 1.0.25, 1.0 HF retract 0.7 mm

* **PrusaSlicer 3 bundle 1.0.15**, regenerated from Prusa FFF 1.0.25. For the INDX: retract speed 45 -> 40 mm/s on all Prusa nozzles, 0.6 nozzle `retract_before_wipe` 0 -> 80 %, 0.8 nozzle retract 0.6 -> 0.7 mm, wipe tower spacing 120 -> 125 %, minimum layer time PLA 0.4 8 -> 9 s, PET 0.4 9 s and 0.25 5 s (new), FLEX 0.4 20 -> 15 s. Print common: `standby_temperature_delta` -110 -> -5 (only with ooze prevention, which is off). The rest of 1.0.25 is MMU, MK4/MK3.9, XL and third-party filament fixes.
* **1.0 HF nozzle (T8): printer retract 0.6 -> 0.7 mm**, following Prusa's 0.8 nozzle in 1.0.25 (our 1.0 values are the 0.8 ones). PS3 bundle and the two PS2 Mixed printers. Most T8 filaments set their own retract length (PETG 1.6, PLA / ASA 0.8), so it only applies to those that do not (PA11 CF, PC Blend CF, PP CF, Sunlu PLA). An estimate, not printed yet.

## 2026-11-18 - Prusa FFF 1.0.24 / PS2 2.5.16 ported, "+ Wiper" dropped from the names

* **PrusaSlicer 3 bundle 1.0.13**, regenerated from Prusa FFF 1.0.24: Prusa's own 0.25 nozzle presets (0.07 / 0.10 / 0.15 mm) and 0.25 / 0.6 / 0.8 filament values, the new 0.30mm Coarse for 0.4 (HF and standard; replaces the 0.30 "Match"), Prusa's new speeds/accelerations for the INDX 0.4 HF presets, PLA min fan 85 -> 100 % on the INDX. Generic PA is split into PA6/PA66/PA612/PA11/PA12. Prusa 1.0.24 limits some filaments (Prusament ASA, PC Blend, PETG CF, TPU 95A, Generic ABS/ASA/PC/FLEX/PVA/BVOH, Woodfill, rPLA) to the 0.4 nozzle on the INDX; the bundle also keeps them on the 1.0 HF nozzle (T8), where the user presets live. All 53 PS3 user presets still resolve.
* **Tool change (PS2, PS3, Orca):** Prusa's per-nozzle flush on the purge station (0.25 / 0.6 / 0.8) and the start G-code without the unrecovered `+ 0.04` retract (cf. prusa3d/PrusaSlicer-settings-prusa-fff#49). Kept: TPU/FLEX hotter clean + 8 s soak, priming heats the nozzles (#53).
* **Removed the extra `G12 S2` quick clean** from the PS3 tool change (Prusa does not have it; it is the fast wipe that threw filament bits on the plate). In PS2 it was already commented out.
* **Renamed printers** (nothing in them is wiper-specific): PS2 `HF0.4 nozzle + Wiper` -> `HF0.4 nozzle (custom)` (the plain name is a Prusa system preset), `HF0.4 nozzle + Wiper + GECO` -> `HF0.4 nozzle + GECO`, `Mixed Nozzles + Wiper` -> `Mixed Nozzles`, `Mixed Nozzles + Wiper + GECO` -> `Mixed Nozzles + GECO`; PS3 `Prusa CORE One INDX + Wiper` -> `Prusa CORE One INDX 8T (custom)`. The old one-off scripts in `scripts/` still use the old names.
* **PS2 T7 (0.25):** retract 0.8 -> 0.7 mm (Prusa's 0.25 value); 0.07 / 0.10 mm presets take Prusa's speeds and accelerations (0.07: outer 80, perimeters 120, small 80 mm/s); new `0.15mm Detail @COREONEINDX 0.25 - T7`.
* **PS2 GECO printers are PLA-only for our filaments:** the two `+ GECO` printers carry the keyword `GECO_COLD_PLATE` in `printer_notes`, and the 25 non-PLA user filaments (PETG, ASA, PA/PC/PP CF, TPU) add `and printer_notes!~/.*GECO_COLD_PLATE.*/`. Prusa's own system filaments cannot be hidden per printer without editing the vendor file.
* **PS2 GECO start G-code check:** if any used tool has a non-PLA filament, the start G-code adds `M117 GECO: PLA only!` and `M862.3 P "GECO-PLA-ONLY"` (a deliberate printer-model mismatch), so the printer warns, or refuses with the model check set to strict. Not yet tested on the printer.
* **PrusaSlicer 3 bundle 1.0.14:** the *GECO (cold)* sheet gets the same PLA-only check in its start G-code.
* **`install.ps1`** (repository root): copies the profiles into the PrusaSlicer 2.x / PrusaSlicer 3 / OrcaSlicer data folders with a backup; README *Install* rewritten. Not yet run on a clean machine.
* New filaments (2026-11-18): GeeeTech PLA Water Blue and GeeeTech PLA Black Carbon Fiber for HF0.4, PS2 and PS3.

## 2026-11-17 - Priming heats the nozzles

* **Fix: "Prime all printing extruders" primed cold.** Prusa's INDX `toolchange_gcode` heats a nozzle only when `layer_num >= 0`; during priming (`layer_num < 0`) it only picked the tool (`T2 S1 L0 D0`), with no `M104`/`M109`. T2-T5 and T0 were primed cold and T0 stayed at the `M104 S120` of the Z homing, so the print started at 120 C. The `else` branch now sets and waits for `first_layer_temperature` of the nozzle (`M104` + `M109`). Patched in the four PrusaSlicer 2.x INDX printer presets, the PrusaSlicer 3 user printer preset "Prusa CORE One INDX + Wiper" and the PrusaSlicer 3 mixed-nozzle bundle (1.0.12 zip). Confirmed on the printer: every nozzle heats and primes correctly. Reported to Prusa: https://github.com/prusa3d/PrusaSlicer-settings-prusa-fff/issues/53

## 2026-11-16 - Sunlu White, Prusament PETG/ASA for 1.0 HF, normal 1.0 HF prints

* **Sunlu High Speed Matte PETG White** for T6 (standard 0.4; cap 11 mm3/s, PA 0.050 estimated from the GeeeTech Std/HF step) and for T8 (copy of the T8 tune, colour #FFFFFF), in PrusaSlicer 2.x, OrcaSlicer and as PrusaSlicer 3 user presets.
* **Prusament PETG @ 1.0HF - T8** (260 C, bed 90/85, cap 30, PA 0.018) and **Prusament ASA @ 1.0HF - T8** (270 C, bed 110, fan 20-30, cap 30, PA 0.007, shrinkage compensation 0.22 % from Prusa's CORE One ASA group). Prusa has no 1.0 mm profiles; both follow Prusa's 0.8 HF values scaled to INDX. Caps and PA are estimates until a flow and a PA test.
* **Normal print presets for the 1.0 HF nozzle (T8)**: 0.30 / 0.40 / 0.50 mm, 2 perimeters, 15 % gyroid, 1.05 mm lines, speeds limited to 30 mm3/s (95 / 70 / 55 mm/s), 2-loop skirt, in PrusaSlicer 2.x and OrcaSlicer. In the PrusaSlicer 3 bundle (1.0.10) the Vase profiles stay as alternatives at 0.40 / 0.50 / 0.60 and "0.50mm Normal" is the default for T8; 0.30 mm is now a layer height on every nozzle.
* **PrusaSlicer 3 bundle 1.0.11 / 1.0.12**: PS3 validates the line widths of *every* tool at the print layer height, even unused ones. The 0.25 mm nozzle (T7) has 0.25 mm lines, so any layer height above 0.20 gave "extrusion width is too low to be printable at current layer height" (only 0.20 worked). The "Match" placeholders now get lines of at least 1.5 x the layer height, capped at 2.48 x the nozzle diameter (PS3 rejects wider: "too large to be printable with the nozzle diameter"). Reported working by the author in PS3 alpha 14 up to 0.60 mm (the 0.60 mm margin on T7 is only 0.02 mm).

## 2026-11-11 - PrusaSlicer 3 mixed nozzles, T6/T7 filaments, TPU

* The TPU part sliced by **PrusaSlicer 3 printed with a better fit** than the PrusaSlicer 2.x one; the cause is how each slicer splits a thin wall into beads, see [prusaslicer-3-alpha.md](prusaslicer-3-alpha.md). Also noted there: alpha 14 crashes when opening a 2.x project with mixed nozzles, and its built-in flow and temperature towers.
* **Infill default 10 % gyroid** everywhere: nine PrusaSlicer 2.x print presets changed (T7 and T6 White from 15 % grid; Speed 120% and T6 TPU from 15 %; T6 CF from 20 %; 0.07 ColorMix from 8 %), and it is the printer default in the PrusaSlicer 3 bundle (1.0.9). OrcaSlicer already had it.
* **OrcaSlicer Ultrafuse TPU**: the filament start G-code came from the Nextruder TPU profile (`M900 K0`, heatbreak temperature) and never set the reduced extruder current. It now sends `M572 S0` and `M906 P2` like PrusaSlicer 2.x and 3.
* The Ultrafuse TPU T6 profile printed well from PrusaSlicer 2.x. The PrusaSlicer 3 G-code for the same part matches it ([comparison](prusaslicer-3-alpha.md#prusaslicer-3-alpha-14-compared-with-prusaslicer-29-observed-10-11-nov-2026)); the OrcaSlicer one has not been re-sliced since the fix.
* **PrusaSlicer 3 alpha 14: mixed-nozzle INDX printer** as a separate preset source (0.4 HF, 0.4 standard, 0.25 and 1.0 HF tools on one printer), generated from Prusa's FFF profiles 1.0.23. See [prusaslicer-3-mixed-nozzles.md](prusaslicer-3-mixed-nozzles.md). Idea from ltlowe's Multi-Size Core One INDX bundle.
* New filaments in all three slicers: **Ultrafuse TPU 95A for T6** (standard 0.4), **Prusament PETG for T7** (0.25). T7 Prusament PLA moved to Prusa's 2.5.15 values (220 C, PA 0.13).
* **Ultrafuse TPU 95A** (all variants): 225 C / 230 first layer, bed 40, fan 20-100 % automatic from BASF's Prusa profile; retract 3 -> 1.5 mm from Prusa's INDX TPU profile.
* **OrcaSlicer Mixed Nozzles machines**: the start G-code declared every tool as high-flow in the nozzle check (`M862.1 ... F1`); T6 and T7 now report `F0`.
* Sliced and compared one TPU part on T6 in all three slicers: each G-code selects tool 6 throughout. PrusaSlicer 3 lacked the TPU hotter clean + soak for the *first* tool; it is now in the mixed bundle's start G-code.

## 2026-11-10 - Skirt and Speed 120 % profiles

* All INDX print/process presets now print a **2-loop skirt** (nozzle clean-up before the part): `skirts = 2` in PrusaSlicer 2.x (ColorMix presets also `skirt_distance` 0 -> 6), `skirts: 2` in the PS3 alpha print presets, `skirt_loops` 2 in OrcaSlicer.
* New **0.20mm Speed 120%** and **0.25mm Speed 120%** presets for the HF 0.4 tools in all three slicers: the stock Balanced / Draft speeds x 1.2 (same as the 120 % speed override on the printer panel), accelerations unchanged, Gyroid infill. PS3 has a `print` + `tool_print` pair for each.
* The slicer still limits speed by each filament's max volumetric speed, so these presets only run faster where the filament cap allows it. Caps are not raised without a max-flow test.
* **GeeeTech PETG** HF 0.4 cap 18 -> **22** mm3/s (prints well at 120 % on T1; no max-flow test yet).

## 2026-11 - credits

* Added a Credits section to the README (Kiddocteur for the TPU tool-change fix, hyiger for the mixed-nozzle INDX profile that documents per-tool filament filtering).

## 2026-11 - TPU tool changes (untested)

* The INDX printer presets of PrusaSlicer 2.x, PrusaSlicer 3 alpha and OrcaSlicer now use a hotter cleaning temperature (target - 25 C instead of
  target - 60 C) and an 8 s soak for flexible filaments only (FLEX / TPU), following a report by Kiddocteur on the Prusa forum.
  See [tpu-toolchange.md](tpu-toolchange.md) for the source and details.

## 2026-11 - publishing

* Added the AGPL-3.0 licence (the presets derive from PrusaSlicer / OrcaSlicer presets, which are AGPL-3.0) and made the repository public.
* Collected profiles, notes and scripts into this repository. INDX only (the Mini IS presets are not included).
  Machine presets for OrcaSlicer were scrubbed of host, user, password, API key and Prusa Connect id.

## 2026-11 - OrcaSlicer defaults

* All OrcaSlicer process presets for the INDX changed from 15 % Grid to **10 % Gyroid**; added Gyroid variants of Fine / Detail / Draft.

## 2026-11 - Sunlu High Speed Matte PETG flow test

* Ran a max-flow tower at 255 C: clean to 34.9 mm3/s. Profile changed from 255 C / cap 22 to **250/245 C, cap 30**.
* Added throw-away FLOWTEST presets (cap 100, layer slowdown off, filament ids 1).
* Compared with Prusament PETG; see [flow-tests.md](flow-tests.md).

## 2026-11 - PETG family

* **GeeeTech PETG Transparent** - slow, glass-clear profile (235/240 C, cap 8, low fan).
* **GeeeTech PETG** - normal/fast profile for any colour (245/250 C, cap 18).
* **Sunlu High Speed Matte PETG**.
* Each for PrusaSlicer 2.x, PrusaSlicer 3 alpha and OrcaSlicer on T1-T5 (HF 0.4), plus T8 (1.0 HF) variants for PS 2.x and Orca.
* Fixed T8 PLA pressure advance values in Orca (0.009 / 0.013 / 0.011) to match the PS 2.x ones.

## Earlier

* Audit and clean-up of the PS 2.x, PS3 alpha and Orca presets for the mixed-nozzle INDX, including the T6 (standard 0.4), T7 (0.25) and
  T8 (1.0 HF) filament sets, CF filaments, TPU flow variants and TriColor Silk PLA.
* Orca compatibility fixes (compat by machine name, visibility in the filament list).
