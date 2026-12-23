# 07_finish.tcl - Stage 7: Fillers, ECO route and redundant vias.
# Run: icc2_shell -f scripts/07_finish.tcl | tee logs/07_finish.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 07 finish: ${blk} ===="

stage_load ${blk}_6_routed

safe fillers {
    set filler_libs [get_lib_cells -quiet {*/FILLCELL_X32 */FILLCELL_X16 */FILLCELL_X8 */FILLCELL_X4 */FILLCELL_X2 */FILLCELL_X1}]
    if {[sizeof_collection $filler_libs] == 0} {
        set filler_libs [get_lib_cells */FILLCELL_X*]
    }
    create_stdcell_filler -lib_cell $filler_libs
    connect_pg_net -automatic
}
safe route_eco { route_eco }
safe red_vias { add_redundant_vias }

stage_save ${blk}_7_finished
