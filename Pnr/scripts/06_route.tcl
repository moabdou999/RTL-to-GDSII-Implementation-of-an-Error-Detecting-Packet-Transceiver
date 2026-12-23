# 06_route.tcl - Stage 6: Routing and post-route optimization.
# Run: icc2_shell -f scripts/06_route.tcl | tee logs/06_route.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 06 route: ${blk} ===="

stage_load ${blk}_5_cts

safe spares {
    add_spare_cells -cell_name SPARE_PREFIX_NAME \
        -lib_cell $spare_lib_cells -num_instances $spare_num \
        -input_pin_connect_type tie_low
    connect_pg_net -automatic
}

safe pre_route_check { check_design -checks pre_route_stage > "${rpt}/05_routing_check_design.rpt" }
safe routeability { check_routability > "${rpt}/05_routing_check_routability.rpt" }

safe route_si          { set_app_options -name time.si_enable_analysis -value true }
safe route_global_td   { set_app_options -name route.global.timing_driven -value true }
safe route_track_td    { set_app_options -name route.track.timing_driven -value true }
safe route_detail_td   { set_app_options -name route.detail.timing_driven -value true }
safe hold_cells        { set_lib_cell_purpose -include hold [get_lib_cells -quiet {*/BUF_X2 */BUF_X1}] }

route_auto
route_opt
connect_pg_net -automatic

check_routes > "${rpt}/05_routing_drc.rpt"
safe route_lvs { check_lvs -max_errors 0 > "${rpt}/05_routing_lvs.rpt" }
check_legality -verbose > "${rpt}/05_routing_legality.rpt"
safe route_congestion { report_congestion > "${rpt}/05_routing_congestion.rpt" }
report_qor > "${rpt}/05_routing_qor.rpt"
report_timing -delay_type max -max_paths 10 -significant_digits 4 > "${rpt}/05_routing_setup.rpt"
report_timing -delay_type min -max_paths 10 -significant_digits 4 > "${rpt}/05_routing_hold.rpt"
report_power > "${rpt}/05_routing_power.rpt"

stage_save ${blk}_6_routed
