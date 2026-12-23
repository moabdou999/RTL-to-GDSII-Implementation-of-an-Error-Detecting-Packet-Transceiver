# 04_place.tcl - Stage 4: Placement.
# Run: icc2_shell -f scripts/04_place.tcl | tee logs/04_place.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 04 place: ${blk} ===="

stage_load ${blk}_3_power

safe ignored_layers { report_ignored_layers > "${rpt}/03_ignored_layers.rpt" }
safe pre_place_check { check_design -checks pre_placement_stage > "${rpt}/03_check_design_pre_placement.rpt" }
safe pre_place_constraints { check_physical_constraints > "${rpt}/03_check_physical_constraints.rpt" }

set_ignored_layers -min_routing_layer metal1 -max_routing_layer metal5
set ties [get_lib_cells -quiet {*/LOGIC0_X1 */LOGIC1_X1}]
set_dont_touch $ties false
set_attribute $ties dont_use false
set_lib_cell_purpose -include optimization $ties
set_app_options -name place.coarse.continue_on_missing_scandef -value true

place_opt
connect_pg_net -automatic
check_legality -verbose > "${rpt}/03_placement_legality.rpt"
safe place_pg { check_pg_connectivity > "${rpt}/03_placement_pg.rpt" }
safe place_congestion { report_congestion > "${rpt}/03_placement_congestion.rpt" }
report_qor                    > "${rpt}/03_placement_qor.rpt"
report_timing -delay_type max -max_paths 10 > "${rpt}/03_placement_setup.rpt"
report_timing -delay_type min -max_paths 10 > "${rpt}/03_placement_hold.rpt"
report_power                  > "${rpt}/03_placement_power.rpt"

stage_save ${blk}_4_placed
