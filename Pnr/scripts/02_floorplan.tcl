# 02_floorplan.tcl - Stage 2: Floorplan and pin placement.
# Run: icc2_shell -f scripts/02_floorplan.tcl | tee logs/02_floorplan.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 02 floorplan: ${blk} (target utilization $util) ===="

stage_load ${blk}_1_imported

initialize_floorplan -core_utilization $util \
    -core_offset [list $io2core $io2core $io2core $io2core]
place_pins -self
report_utilization > "${rpt}/01_floorplan_utilization.rpt"

set fp_util [rpt_match "${rpt}/01_floorplan_utilization.rpt" {Utilization Ratio:\s*([0-9.]+)} "N/A"]
if {$fp_util ne "N/A" && $fp_util > 0.93} {
    error "floorplan utilization $fp_util exceeds safe limit 0.93 (would over-utilize after CTS / risk ICC2 crash)"
}

stage_save ${blk}_2_fp
