# 05_cts.tcl - Stage 5: Clock-tree synthesis.
# Run: icc2_shell -f scripts/05_cts.tcl | tee logs/05_cts.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 05 cts: ${blk} ===="

stage_load ${blk}_4_placed

safe cts_precheck { check_design -checks pre_placement_stage > "${rpt}/04_cts_check_design.rpt" }
safe cts_check_tree { check_clock_tree > "${rpt}/04_cts_check_clock_tree.rpt" }
safe cts_tree_before { report_clock_settings > "${rpt}/04_cts_clock_settings_before.rpt" }

safe cts_driver { set_driving_cell -lib_cell $cts_driver_cell -pin $cts_driver_pin [get_ports clk] }

safe cts_target_early { set_clock_tree_options -clock clk -target_latency $cts_target_early_delay }
safe cts_target_skew  { set_clock_tree_options -clock clk -target_skew $cts_target_skew }
safe cts_max_cap      { set_max_capacitance $cts_max_capacitance -clock_path [get_clocks clk] }
safe cts_max_tran     { set_max_transition $cts_max_transition -clock_path [get_clocks clk] }
safe cts_max_fanout_app { set_app_options -name cts.common.max_fanout -value $cts_max_fanout }
safe cts_hold_effort  { set_app_options -name clock_opt.hold.effort -value high }

safe cts_cells {
    set_lib_cell_purpose -exclude cts [get_lib_cells */*]
    set_lib_cell_purpose -include cts [get_lib_cells */CLKBUF*]
}
safe cts_hold_cells { set_lib_cell_purpose -include hold [get_lib_cells {*/BUF_X2 */BUF_X1}] }

safe cts_ndr {
    create_routing_rule $cts_ndr_rule -widths $cts_ndr_widths -spacings $cts_ndr_spacings
    set_clock_routing_rules -rules $cts_ndr_rule -min_routing_layer metal3 -max_routing_layer metal5
}
safe cts_report_settings {
    report_clock_settings > "${rpt}/04_cts_clock_settings.rpt"
    report_clock_tree_options > "${rpt}/04_cts_clock_tree_options.rpt"
}

clock_opt -from build_clock -to route_clock
connect_pg_net -automatic
check_legality -verbose > "${rpt}/04_cts_legality.rpt"
safe cts_reports {
    report_clock_qor -type summary > "${rpt}/04_cts_clock_qor.rpt"
    report_clock_timing -type skew > "${rpt}/04_cts_clock_skew.rpt"
}
safe cts_timing_summary { report_clock_timing -type summary > "${rpt}/04_cts_clock_summary.rpt" }
safe cts_util { report_utilization > "${rpt}/04_cts_utilization.rpt" }
report_qor > "${rpt}/04_cts_qor.rpt"
report_timing -delay_type max -max_paths 10 > "${rpt}/04_cts_setup.rpt"
report_timing -delay_type min -max_paths 10 > "${rpt}/04_cts_hold.rpt"
safe cts_violators { report_constraints -all_violators > "${rpt}/04_cts_violations.rpt" }
checkpoint ${blk}_5_cts_initial

clock_opt -from final_opto -to final_opto
connect_pg_net -automatic

stage_save ${blk}_5_cts
