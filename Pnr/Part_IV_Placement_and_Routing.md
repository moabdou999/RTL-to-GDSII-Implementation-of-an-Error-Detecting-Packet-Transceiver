# Part IV - Placement and Routing

> **Status:** final report. All numbers below come from the verified ICC2
> (O-2018.06-SP1) PnR runs and the PrimeTime (O-2018.06-SP1) post-layout STA runs in
> `work/Pnr`. All screenshots are real ICC2 captures of the final `transceiver_u085`
> run (`transceiver_sweep.nlib:transceiver_u085`).
>
> **Reference design:** `transceiver`, Nangate 45 nm Open Cell Library,
> FreePDK45_10m_fixed.tf, clock `clk` = 4.0 ns (250 MHz), 143 synthesized leaf cells
> (27 sequential), 279.832 um2 pre-layout cell area, 28 top-level port bits, four RTL
> modules (`tx`, `rx_parity_checker`, `rx`, `transceiver`).

---

## Introduction

The synthesized netlist `work/Synthesis/Results/Outputs/min_max/transceiver.v` (the
bc/wc `min_max` run: SS 0.95 V / 125 C max, FF 1.25 V / -40 C min) was placed and
routed with **Synopsys IC Compiler II (O-2018.06-SP1)** using a 5.0 um core-to-die margin
and a power grid made of a metal5/metal6 ring plus vertical-only metal6 mesh straps.

Three density targets were run through the complete flow and are the only valid final
results: **0.50 (`transceiver_u050`), 0.70 (`transceiver_u070`), and 0.85
(`transceiver_u085`)**. All three pass with zero DRC, zero LVS opens/shorts, zero PG
floating objects, zero placement-legality violations, and zero PrimeTime violators across
all corners and both max/min SPEF.

**Highest verified clean utilization: target 0.85 (`transceiver_u085`), 89.43 %
effective logical utilization (`utilization_summary.txt` `ActUtil`) / 88.03 % site-row
utilization (`report_utilization`).** Targets above 0.85 are not part of the qualified
final sweep; the floorplan guard in the scripts rejects targets above 0.93. Earlier
exploratory runs on the older 154-cell netlist (including the old 0.80/0.90 points and
the old Dec-21 reports/screenshots) are superseded and are not used anywhere in this
report or in the clean repository.

**Hold-fix and CTS change relative to the earlier exploration.** Earlier runs showed
hold/removal violations in PrimeTime because the clock tree had 5-6 levels (up to 6 clock
repeaters, ~0.34 ns insertion at SS125), while ICC2 only saw the `ss0p95vn40c` library.
The final flow fixes this at the source:

- **27 explicit IO hold buffers** (`BUF_X1`, `dont_touch`) are inserted before
  `initialize_floorplan`, one on every top-level port bit except `clk` (13 inputs and
  14 outputs; `00_io_hold_buffers.rpt`: `inserted=27 failed=0 new_cells=27`). The core
  area therefore scales with the buffers included.
- **CTS is simplified** to `target_latency 0.0` and `max_fanout 30`, giving a
  **1-level clock tree with 0 repeaters** for the 27 sequential sinks: latency ~0.00 ns
  and global skew 0.00 ns.
- Because the IO hold buffers are always present, the achieved effective utilization is
  higher than the nominal floorplan target at every point (52.49 / 75.43 / 89.43 %); this
  is intentional and is the trade-off that closed hold and removal cleanly.

The flow follows the Part IV laboratory stages: floorplan -> power/ground connection ->
placement -> clock-tree synthesis -> routing -> verification -> RC extraction -> sign-off
STA. Because the laboratory notes use the legacy ICC command set, the equivalent ICC2
commands are listed in Section IV.1.

---

## IV.1 Physical Design TCL Scripts

The scripts are adapted from the legacy ICC (Milkyway) `mips_16` reference script, not
copied from an earlier report. Each reference command is mapped to its ICC2
O-2018.06 equivalent:

| Stage | Reference ICC script (`mips_16`) | ICC2 equivalent used for `transceiver` |
|---|---|---|
| Design setup | `create_mw_lib`, `set_tlu_plus_files`, `import_designs`, `source ../syn/cons/cons.tcl`, `set_propagated_clock` | `create_lib`, `read_parasitic_tech`, `read_verilog` / `copy_block` / `link_block`, `read_sdc Pnr/cons.tcl` in both scenarios, `set_propagated_clock` |
| Floorplanning | `create_floorplan -core_utilization ... -left/bottom/right/top_io2core ...` | `initialize_floorplan -core_utilization $util -core_offset {5 5 5 5}`, `place_pins -self` |
| Power network | `derive_pg_connection`, `set_fp_rail_constraints`, `create_fp_virtual_pad`, `synthesize_fp_rail`, `commit_fp_rail`, `preroute_standard_cells`, `add_tap_cell_array` | `create_net`, `connect_pg_net`, `create_pg_ring_pattern`, `create_pg_mesh_pattern` (with boundary PG pin extension), `create_pg_std_cell_conn_pattern`, `compile_pg`; optional TAP array if a TAP cell exists |
| Placement | `report_ignored_layers`, `check_physical_design -stage pre_place_opt`, `check_physical_constraints`, `place_opt`, `psynopt`, `check_legality` | same checks/report, `place_opt` (includes physical-synthesis optimization), `check_legality -verbose` |
| Clock-tree synthesis | `set_driving_cell`, `set_clock_tree_options`, `set_clock_tree_references */CLKBUF*`, `define_routing_rule my_route_rule` (M3-M5 NDR), `clock_opt -only_cts -no_clock_route`, `clock_opt -only_psyn -no_clock_route`, `route_group -all_clock_nets` | `set_driving_cell`, `set_clock_tree_options` (`target_latency 0.0`, `target_skew 0.5`), `cts.common.max_fanout 30`, `set_lib_cell_purpose -include cts` + `set_clock_tree_references`, `create_routing_rule` + `set_clock_routing_rules` (M3-M5), `clock_opt -from build_clock -to route_clock`, `clock_opt -from final_opto -to final_opto` |
| Routing | `insert_spare_cells` (NOR2_X4/NAND2_X4, tie), `check_physical_design`, `check_routeability`, `set_route_options`, `set_si_options`, `set_fix_hold`, `set_prefer -min {BUF_X2 BUF_X1}`, `route_opt`, `psynopt -only_hold_time -congestion` | `add_spare_cells` (same cells; 1 each), checks, timing/crosstalk-driven `route.*` app options + `time.si_enable_analysis`, `set_fix_hold`, `set_prefer`, `route_auto` + `route_opt` |
| Finishing | `insert_stdcell_filler` (FILLCELL_X32..X1), `route_zrt_eco`, `insert_zrt_redundant_vias` | `create_stdcell_filler` (same list), `route_eco`, `add_redundant_vias` |
| Physical verification | `verify_zrt_route`, `verify_lvs`, `verify_pg_nets`, `check_legality` | `check_routes`, `check_lvs`, `check_pg_connectivity`, `check_pg_drc`, `check_legality` |
| RC extraction / export | `extract_rc`, `write_parasitics`, `write_stream`, `change_names`, `write_verilog -pg` / plain | `read_parasitic_tech` (Cmax/Cmin TLU+), `write_parasitics -format spef` (slow/fast), `write_gds` (local merge in `/tmp/transceiver_stage`, then copy back), `change_names`, `write_verilog`, plus `write_def` and `write_sdc` |

**Transceiver-specific scaling vs the reference:** the reference uses util 0.25,
12.4 um io2core, a 5 um wide M7-M10 ring/strap grid and 40 X4 spare cells for the
407 um `mips_16` die. For `transceiver` (143 synthesized cells, 172 logical cells after
the 27 IO hold buffers and 2 spare cells) the script uses util 0.85, 5.0 um io2core, an
M5/M6 ring with vertical-only M6 straps (0.56 um width), and 1 + 1 spare cells.
`cons.tcl` is sourced in both ICC2 scenarios and in PrimeTime.

Scripts:

- `work/Pnr/pnr.tcl` - unified all-in-one ICC2 PnR workflow (init -> IO hold buffers ->
  floorplan -> PG -> placement -> CTS -> routing -> finishing -> verification -> reports
  -> extraction/export). Runs one target utilization set by `set util 0.85` near the top
  of the script; a floorplan guard aborts runs above 0.93 utilization.
- `work/Pnr/scripts/` - the same flow split into one script per stage, each runnable
  alone against the saved NDM checkpoints. The target utilization is set once by
  `set util 0.85` in `scripts/00_common.tcl`; block, checkpoint, report and output names
  are derived automatically (`0.85` -> `transceiver_u085`):

| Step | Script | Input checkpoint | Output checkpoint |
|---|---|---|---|
| Shared settings / helpers | `scripts/00_common.tcl` | - | - |
| 1. Design initialization | `scripts/01_init.tcl` | fresh NDM library (rebuilt each run) | `<blk>_1_imported` |
| 2. Floorplanning | `scripts/02_floorplan.tcl` | `<blk>_1_imported` | `<blk>_2_fp` |
| 3. Power planning | `scripts/03_power.tcl` | `<blk>_2_fp` | `<blk>_3_power` |
| 4. Placement | `scripts/04_place.tcl` | `<blk>_3_power` | `<blk>_4_placed` |
| 5. Clock-tree synthesis | `scripts/05_cts.tcl` | `<blk>_4_placed` | `<blk>_5_cts` |
| 6. Routing | `scripts/06_route.tcl` | `<blk>_5_cts` | `<blk>_6_routed` |
| 7. Chip finishing | `scripts/07_finish.tcl` | `<blk>_6_routed` | `<blk>_7_finished` |
| 8. Physical verification + reports | `scripts/08_verify.tcl` | `<blk>_7_finished` | `<blk>_7_signoff_final` |
| 9. RC extraction + layout export + summary row | `scripts/09_export.tcl` | `<blk>_7_signoff_final` | `output/<blk>/` files |

- `work/Pnr/pt_pnr.tcl` - complete PrimeTime multi-corner post-layout STA workflow with
  SPEF for utilizations `{0.85 0.70 0.50}` x `{SS125, SSn40, TT, FF, FFn40}` x
  `{max, min}` SPEF (30 analyses). Physical-only `TAP`/`FILLCELL_*` instances are
  stripped from a temporary STA netlist copy before reading.
- `work/Pnr/cons.tcl` - 4 ns clock, 2 ns max input/output delay, 0.35 ns setup
  uncertainty, plus minimum I/O delays from the reference report (0.1 ns data inputs,
  0.9 ns `rst_n`, -0.04 ns outputs) to close hold/removal checks.

Run commands (inside the Linux VM):

```bash
cd /mnt/hgfs/shared_folder/work/Pnr
icc2_shell -f pnr.tcl          # all-in-one single-utilization flow (default 0.85 -> u085)
pt_shell   -f pt_pnr.tcl       # post-layout STA using cons.tcl (mode=check)

# Or run the stages one at a time (same single-utilization setting in 00_common.tcl):
icc2_shell -f scripts/01_init.tcl      | tee logs/01_init.log
icc2_shell -f scripts/02_floorplan.tcl | tee logs/02_floorplan.log
# ... through scripts/09_export.tcl
```

**Changing the utilization:** edit the single `set util 0.85` line - in
`scripts/00_common.tcl` for the stage scripts, or in `pnr.tcl` for the all-in-one script -
then rerun. Block names, checkpoints, reports and outputs are derived from the value
(`0.50` -> `transceiver_u050`, `0.70` -> `transceiver_u070`, `0.85` ->
`transceiver_u085`). For the stage flow, rerun from `scripts/01_init.tcl` (it creates a
fresh NDM library and resets the summary table) through `scripts/09_export.tcl`; for the
all-in-one flow simply rerun `pnr.tcl`. Only the final points 0.50/0.70/0.85 are kept in
the clean repository; the floorplan guard rejects targets > 0.93.

---

## IV.2 Floorplan, Placement and Clock-Tree Synthesis

### IV.2.1 Floorplanning

`initialize_floorplan` creates the standard-cell rows; pins are placed on the block
boundary with `place_pins -self`. Signals are routed on metal1-metal5 (M1/M3/M5 horizontal,
M2/M4 vertical). The 27 `BUF_X1` IO hold buffers are inserted before floorplanning, so
the core is sized with them included.

| Block | Target | Logical cell area (um2) | Report util. (`report_utilization`) | Effective logical util. (`ActUtil`) | Core area (um2) | Chip area (um2) |
|---|---|---|---|---|---|---|
| transceiver_u050 | 0.50 | 306.166 | 51.66 % | 52.49 % | 583.338 | 1166.438 |
| transceiver_u070 | 0.70 | 306.166 | 74.25 % | 75.43 % | 405.916 | 909.016 |
| **transceiver_u085** | **0.85** | **306.166** | **88.03 %** | **89.43 %** | **342.342** | **812.442** |

The logical netlist at every point has 172 standard cells (143 synthesized + 27 IO hold
buffers + 2 spare cells `NAND2_X4`/`NOR2_X4`, 27 sequential) and 306.166 um2 cell area.
`report_utilization` reports `Total Area of cells = 301.378 um2` (it excludes the two
spare cells, 2 x 2.394 = 4.788 um2); the summary `ActUtil` uses the full logical cell
area 306.166 / core area. Both are listed here so the two utilization conventions cannot
be confused. Post-route `design.rpt` also includes 112-439 physical-only cells
(TAP/fillers/spares depending on core size) in the total leaf-cell count.

![Figure 1. `transceiver_u085_2_fp` floorplan checkpoint: die boundary, core boundary, and boundary pins. At this floorplan checkpoint the cells are still unplaced (the cell stack is drawn at the origin); site rows are not separately rendered at this zoom.](screenshots/fig_floorplan_u085.png)

### IV.2.2 Power Planning

`VDD`/`VSS` are created and connected with `connect_pg_net`. The power grid is a metal5/
metal6 core ring with vertical-only metal6 mesh straps and metal1 standard-cell rails.
Vertical-only straps avoid the horizontal metal5 strap/metal1 rail via-stack conflict
that previously left standard-cell rails floating after DRC fixing. At all three verified
points: PG DRC = clean (`No errors found`), floating wires/vias/std cells/terminals = 0,
and LVS reports 0 opens / 0 shorts.

![Figure 2. `transceiver_u085_3_power`: M5/M6 power ring, vertical M6 mesh straps and M1 standard-cell rails.](screenshots/fig_pg_mesh_u085.png)

### IV.2.3 Placement

`place_opt` performs timing-driven placement with legalization. At all three verified
points: 0 placement-legality violations, 0 setup/hold/max-transition/max-capacitance
violations, 172 standard cells after optimization (27 sequential, 306.166 um2), 199
nets in the routed database and 28 top-level port bits.

![Figure 3. `transceiver_u085_4_placed`: placed standard cells inside the u085 core (PG mesh visible behind).](screenshots/fig_placement_u085.png)

### IV.2.4 Clock-Tree Synthesis

`clock_opt` builds and routes the clock with an M3-M5 routing rule (`clock_ndr`),
`target_latency 0.0`, and `cts.common.max_fanout 30`. Because 27 sinks are below the
fanout limit, ICC2 builds a single-level clock network directly from the `clk` port with
no repeater insertion. Reported clock metrics at all three points (u085 `04_cts_clock_qor.rpt`) are:

| Metric | Value (u050 / u070 / u085) |
|---|---|
| Clock sinks | 27 |
| Clock tree levels | 1 |
| Clock repeaters inserted | 0 |
| Clock repeater area | 0.00 um2 |
| Clock std-cell area | 0.00 um2 (fast) / 0.01 um2 (slow) |
| Max latency | 0.00 ns (fast) / 0.01 ns (slow) |
| Global skew | 0.00 ns |
| Trans / cap DRC count | 0 / 0 |
| Clock skew report (`04_cts_clock_skew.rpt`) | latency 0.00 ns, skew 0.00 ns (`rp-+`, fast) |

![Figure 4. `transceiver_u085_5_cts` clock schematic (collapsed): the `clk` port drives 27 clock leaves directly, confirming the 1-level, 0-repeater tree.](screenshots/fig_clock_tree_u085.png)

![Figure 5. `transceiver_u085_5_cts` clock schematic (expanded `clock_leaves`): 27 leaf sink cells driven by the single-level clock network.](screenshots/fig_clock_tree_leaves_u085.png)

![Figure 6. `reports/transceiver_u085/04_cts_clock_qor.rpt`: 27 sinks, 1 level, 0 clock repeaters, 0.00 ns skew, 0 DRCs.](screenshots/fig_cts_clock_qor_u085.png)

![Figure 7. `reports/transceiver_u085/04_cts_clock_skew.rpt`: clock timing skew report, latency 0.00 ns and skew 0.00 ns.](screenshots/fig_cts_clock_skew_u085.png)

---

## IV.3 Routing and Final Layout

Routing uses `route_auto` + `route_opt` (SI/timing/DRC driven), limited to metal1-metal5.

| Block | Nets | Wire length, DRC report (um) | Routed wire length (um) | Wires | Contacts | DRCs | Opens |
|---|---|---|---|---|---|---|---|
| transceiver_u050 | 199 | 1458 | 1435 | 1208 | 1002 | 0 | 0 |
| transceiver_u070 | 199 | 1405 | 1378 | 1279 | 1130 | 0 | 0 |
| **transceiver_u085** | **199** | **1384** | **1360** | **1404** | **1109** | **0** | **0** |

The `transceiver_u085` routed wirelength is 1360 um (`06_finish_drc.rpt`, also the
`WireLen` column in `utilization_summary.txt`); `design.rpt` reports 1399.50 um total
(including pin-access/other wire segments). Routing DRCs remain 0 as the core shrinks.
Redundant-via conversion at u085 is 92.43 % (1025 / 1109 vias).

![Figure 8. `transceiver_u085_7_signoff_final`: final routed layout with all signal and power layers visible.](screenshots/fig_routed_u085.png)

![Figure 9. Zoomed `transceiver_u085_7_signoff_final` routing detail: standard cells, M1-M5 signal routing and vias (M6 power straps visible).](screenshots/fig_routing_detail_u085.png)

---

## IV.4 Area and Utilization

| Metric | u050 | u070 | u085 |
|---|---|---|---|
| Target utilization | 50 % | 70 % | 85 % |
| `report_utilization` ratio | 51.66 % | 74.25 % | **88.03 %** |
| Effective logical util. (`ActUtil`) | 52.49 % | 75.43 % | **89.43 %** |
| Final logical cell area (um2) | 306.166 | 306.166 | **306.166** |
| `report_utilization` cell area (um2) | 301.378 | 301.378 | 301.378 |
| Core area (um2) | 583.338 | 405.916 | **342.342** |
| Chip area (um2) | 1166.438 | 909.016 | **812.442** |
| Leaf cells (standard) / total incl. physical | 172 / 611 | 172 / 479 | 172 / 284 |
| ICC2 setup WNS (ns) | +1.4260 | +1.4277 | **+1.4277** |
| ICC2 hold WNS (ns) | +0.0603 | +0.0575 | **+0.0599** |
| Routed wirelength (um) | 1435 | 1378 | **1360** |
| DRC / LVS opens / shorts | 0 / 0 / 0 | 0 / 0 / 0 | 0 / 0 / 0 |
| PG floating objects | 0 | 0 | 0 |
| Status | PASS | PASS | **PASS** |

From u050 to u085, core area falls **41.3 %** (583.34 -> 342.34 um2), die area falls
**30.3 %** (1166.44 -> 812.44 um2), and routed wirelength falls **5.2 %** (1435 -> 1360
um) with positive timing and zero DRC/LVS/PG errors. 0.85 is the highest verified clean
target; the achieved 88.03 % site-row utilization (89.43 % including the two spare cells)
is the highest verified clean point for this design.

---

## IV.5 DRC and LVS Verification

| Check | u050 | u070 | u085 |
|---|---|---|---|
| Routing DRCs (`Total number of DRCs`) | 0 | 0 | 0 |
| Open nets (`check_routes`) | 0 | 0 | 0 |
| LVS short violations | 0 | 0 | 0 |
| LVS open nets | 0 | 0 | 0 |
| LVS floating route violations | 0 | 0 | 0 |
| PG floating wires / vias / std cells / terminals | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 |
| PG DRC (`check_pg_drc`) | clean | clean | clean |
| Placement legality violations | 0 | 0 | 0 |
| Max-transition / max-capacitance / min-capacitance violations | 0 / 0 / 0 | 0 / 0 / 0 | 0 / 0 / 0 |

All checks pass cleanly at u050/u070/u085. The final sign-off deliverables for the
selected point are in `work/Pnr/output/transceiver_u085/`.

![Figure 10. `reports/transceiver_u085/06_finish_drc.rpt` Verify Summary: 199 nets, 0 open nets, 0 DRCs, no antenna rules defined; redundant-via conversion shown above.](screenshots/fig_finish_drc_u085.png)

![Figure 11. `reports/transceiver_u085/06_finish_pg.rpt`: VDD and VSS PG connectivity, all floating counts 0 (284 standard cells at u085).](screenshots/fig_finish_pg_u085.png)

![Figure 12. `reports/transceiver_u085/06_finish_lvs.rpt`: 199 input nets, 0 short violations, 0 open nets, 0 floating route violations.](screenshots/fig_finish_lvs_u085.png)

---

## IV.6 RC Extraction and SPEF

Parasitic tech files `FreePDK45_10m_Cmax.tlup` / `FreePDK45_10m_Cmin.tlup` are read with
`FreePDK45_10m.map` and tied to slow (maxTLU) / fast (minTLU) corners at -40 C. Exported
for all three final points (`u050`, `u070`, `u085`) in
`work/Pnr/output/transceiver_uXXX/`:

- `transceiver.spef.max.maxTLU_-40.spef`, `transceiver.spef.min.minTLU_-40.spef`
- `transceiver_icc.v`, `transceiver_icc_nopg.v`, `transceiver.sdc`
- `transceiver.def`, `transceiver.gds`

All GDS files are merged layouts of ~925-928 KB (local std-cell GDS merge in
`/tmp/transceiver_stage`, copied back to the shared folder; no `STREAM-004`).

---

## IV.7 Post-Layout Multi-Corner Timing Analysis

ICC2 post-route timing with `cons.tcl` (4 ns clock, I/O delays and minimum I/O delays;
internal timing groups):

| Block | Setup WNS (ns) | Hold WNS (ns) | Violating paths |
|---|---|---|---|
| u050 | +1.4260 | +0.0603 | 0 |
| u070 | +1.4277 | +0.0575 | 0 |
| u085 | +1.4277 | +0.0599 | 0 |

**PrimeTime post-layout STA with SPEF** (`pt_pnr.tcl`, `mode = check`): 3 points x 5
corners x 2 SPEF modes = **30 analyses**, all completed with **0 violators**; all 30
`*_violators.rpt` files contain no `VIOLATED` entry. `pt_pnr.log` contains no Error or
Warning entries (PrimeTime's informational diagnostics line reports 90 informational
warnings such as unused library cells and parasitic-log notices; 0 errors). The only
`check_timing` note is informational: `There are 14 ports with parasitics but with no
driving cell.`

Per point/corner table below is the worst of the max/min SPEF runs (ns):

| Point | Corner | Setup WNS | Hold WNS (clk group) | Reset removal WNS | Worst hold/removal (`HoldAllWNS`) |
|---|---|---|---|---|---|
| u050 | SS125 | +0.8057 | +0.2268 | +0.1042 | +0.1042 |
| u050 | SSn40 | +1.4281 | +0.0615 | +0.7533 | +0.0615 |
| u050 | TT | +1.4038 | +0.0673 | +0.7029 | +0.0673 |
| u050 | FF | +1.5062 | +0.0261 | +0.7962 | +0.0261 |
| u050 | FFn40 | +1.5323 | +0.0140 | +0.8314 | +0.0140 |
| u070 | SS125 | +0.8109 | +0.2273 | +0.1045 | +0.1045 |
| u070 | SSn40 | +1.4299 | +0.0610 | +0.7532 | +0.0610 |
| u070 | TT | +1.4057 | +0.0668 | +0.7028 | +0.0668 |
| u070 | FF | +1.5048 | +0.0258 | +0.7960 | +0.0258 |
| u070 | FFn40 | +1.5317 | +0.0137 | +0.8311 | +0.0137 |
| u085 | SS125 | +0.8108 | +0.2277 | +0.1051 | +0.1051 |
| u085 | SSn40 | +1.4300 | +0.0608 | +0.7537 | +0.0608 |
| u085 | TT | +1.4057 | +0.0666 | +0.7031 | +0.0666 |
| u085 | FF | +1.5053 | +0.0256 | +0.7965 | +0.0256 |
| u085 | FFn40 | +1.5322 | +0.0136 | +0.8317 | +0.0136 |

Worst margins over all 30 analyses:

| Metric | Slack (ns) | Where |
|---|---|---|
| Setup WNS | **+0.805693** | u050, SS125, max SPEF |
| Data-hold WNS (clk group) | **+0.013585** | u085, FFn40, min SPEF (also `HoldAllWNS`) |
| Reset-removal WNS | **+0.104230** | u050, SS125, max SPEF |

At the selected point u085 the worst setup slack is **+0.810839 ns** (SS125 max SPEF),
worst data-hold slack is **+0.013585 ns** (FFn40 min SPEF), and worst reset-removal slack
is **+0.105148 ns** (SS125 max SPEF). All margins are positive; no timing, hold, or
removal violations remain.

Excerpt from the final `pt_reports/pt_summary.txt` (header and worst u085 rows):

```text
Point  Corner Mode  OpCond     SetupWNS    HoldAllWNS  HoldClkWNS  ResetRemWNS
u085   SS125  max   slow       0.810839    0.105148    0.227846    0.105148
u085   FFn40  min   low_temp   1.532927    0.013585    0.013585    0.831790
u050   SS125  max   slow       0.805693    0.104230    0.226931    0.104230
```

---

## IV.8 Post-Layout Power and Performance

Power (ICC2 `report_power`, slow corner 0.95 V, -40 C, 2 significant digits):

| Block | Internal (uW) | Switching (uW) | Dynamic (uW) | Leakage (uW) | Total (uW) |
|---|---|---|---|---|---|
| u050 | 39.7 | 11.1 | 50.8 | 1.45 | 52.2 |
| u070 | 39.7 | 11.1 | 50.8 | 1.45 | 52.2 |
| **u085** | **39.7** | **11.0** | **50.8** | **1.45** | **52.2** |

Performance: the 4.0 ns clock (250 MHz) is met with +1.4277 ns internal ICC2 setup slack
and +0.8108 ns worst-corner PrimeTime setup slack at u085. The design is density-limited,
not timing-limited; the clock tree has zero repeaters and zero global skew.

### Final PPA Summary (pre-layout vs post-layout u085)

| Metric | Pre-layout (Synthesis, min_max) | Post-layout (PnR u085) |
|---|---|---|
| Technology | Nangate 45 nm | Nangate 45 nm |
| Clock period / freq. | 4.0 ns / 250 MHz | 4.0 ns / 250 MHz |
| Leaf cells | 143 (116 comb + 27 seq) | 172 logical (143 + 27 IO hold buffers + 2 spare) / 284 incl. physical |
| Cell area (um2) | 279.832 | 306.166 logical (`report_utilization` 301.378) |
| Core / chip area (um2) | - | 342.342 / 812.442 |
| Core utilization | - | **88.03 %** (`report_utilization`) / **89.43 %** (`ActUtil`) |
| Setup WNS (ns) | +0.48 (internal, ideal clock, ss0p95v125c) | +0.8108 (PrimeTime, SS125) / +1.4277 (ICC2) |
| Hold WNS (ns) | +0.06 (min path, ideal clock) | +0.013585 (PrimeTime, FFn40, clk group) / +0.0599 (ICC2) |
| Routed wirelength (um) | - (wire-load model) | 1360 |
| Dynamic power (uW) | 51.91 | 50.8 |
| Leakage power (uW) | 3.52 | 1.45 |
| Total power (uW) | 55.43 | 52.2 |
| Routing DRC / opens | - | 0 / 0 |
| LVS opens / shorts | - | 0 / 0 |
| PG floating objects | - | 0 |

*Power differs between corners/temperatures: synthesis used the ss0p95v125c library
(0.95 V, 125 C) with a wire-load model, while the PnR `report_power` uses slow 0.95 V at
-40 C with extracted layout parasitics, so the totals are not strictly comparable.*

From u050 to u085: core area -41.3 %, die area -30.3 %, routed wirelength -5.2 %, timing
positive at all corners, all DRC/LVS/PG checks clean.

---

## Scripts and Deliverables

- ICC2 P&R workflow (all-in-one): `work/Pnr/pnr.tcl` (default `set util 0.85`)
- ICC2 per-stage scripts: `work/Pnr/scripts/00_common.tcl` + `01_init.tcl` through
  `09_export.tcl` (single `set util 0.85` in `00_common.tcl`)
- PrimeTime post-layout STA: `work/Pnr/pt_pnr.tcl`
- Timing constraints: `work/Pnr/cons.tcl`
- Final summary: `work/Pnr/utilization_summary.txt`, `work/Pnr/final_sweep_summary.md`
- ICC2 reports: `work/Pnr/reports/transceiver_u{050,070,085}/`
- Layout exports: `work/Pnr/output/transceiver_u{050,070,085}/`
- PrimeTime reports: `work/Pnr/pt_reports/` (`pt_summary.txt` + 30 analyses x 7 reports)
- Run logs: `work/Pnr/pnr_run_u{050,070,085}.log`, `work/Pnr/pt_pnr.log`
- Screenshots: `work/Pnr/screenshots/` (final u085 captures, reproduced in `report/figures/`)
