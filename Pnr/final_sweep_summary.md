# Part IV final sweep summary (transceiver)

Final valid PnR points, all from the 143-cell `min_max` synthesis netlist
(`work/Synthesis/Results/Outputs/min_max/transceiver.v`, 279.832 um2 pre-layout,
27 sequential, 28 top-level port bits) with 27 explicit `BUF_X1` IO hold buffers and the
1-level / 0-repeater CTS fix. Only `u050`, `u070`, `u085` are valid final results.

| Block | Target | ActUtil | report_utilization | SetupWNS (ICC2) | HoldWNS (ICC2) | CellArea | DRCs | LVS | PGfloat | WireLen (routed) | CoreArea | ChipArea | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| transceiver_u050 | 0.50 | 52.49 % | 51.66 % | +1.4260 | +0.0603 | 306.17 | 0 | 0/0 | 0 | 1435 | 583.338 | 1166.438 | PASS |
| transceiver_u070 | 0.70 | 75.43 % | 74.25 % | +1.4277 | +0.0575 | 306.17 | 0 | 0/0 | 0 | 1378 | 405.916 | 909.016 | PASS |
| **transceiver_u085** | **0.85** | **89.43 %** | **88.03 %** | **+1.4277** | **+0.0599** | **306.17** | **0** | **0/0** | **0** | **1360** | **342.342** | **812.442** | **PASS** |

- `ActUtil` = logical netlist cell area 306.166 / core area (from
  `utilization_summary.txt`); `report_utilization` uses `Total Area of cells = 301.378`
  (excludes the two spare X4 cells, 4.788 um2).
- Logical standard cells: 172 = 143 synthesized + 27 `BUF_X1` IO hold buffers (13 inputs,
  14 outputs; `00_io_hold_buffers.rpt`: `inserted=27 failed=0 new_cells=27`) + 2 spare
  cells (`NAND2_X4`, `NOR2_X4`).
- CTS: 27 sinks, 1 level, 0 repeaters, 0.00 ns global skew (`04_cts_clock_qor.rpt`).
- Checks: routing DRC 0, opens 0, LVS shorts 0 / opens 0, PG floating 0, PG DRC clean,
  placement legality 0 violations, max-transition/cap violations 0.
- PrimeTime (`pt_pnr.tcl`, mode=check): 30 analyses (3 utils x 5 corners x 2 SPEF),
  0 violators. Worst setup +0.805693 ns (u050 SS125 max), worst hold +0.013585 ns
  (u085 FFn40 min), worst reset removal +0.104230 ns (u050 SS125 max).
- Exports per point (`output/transceiver_uXXX/`): merged GDS (~925-928 KB), DEF, SDC,
  max/min SPEF, `transceiver_icc.v`, `transceiver_icc_nopg.v`.
- Superseded and excluded from this package: earlier 154-cell runs, old u080/u090
  artifacts, old Dec-21 reports/screenshots, and stale ECO hold-fix reports.

Full report: `report/Part_IV_Placement_and_Routing.md` (source draft:
`work/Pnr/PART_IV_REPORT_DRAFT.md`).
