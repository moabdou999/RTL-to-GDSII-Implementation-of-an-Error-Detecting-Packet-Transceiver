# pnr.tcl - unified all-in-one single-utilization ICC2 PnR flow for transceiver.
# Run: icc2_shell -f pnr.tcl | tee pnr_run.log

# ------------------------------------------------------------------------------
# 0. User settings
# ------------------------------------------------------------------------------
set pnr_dir   "/mnt/hgfs/shared_folder/work/Pnr"
set syn_dir   "/mnt/hgfs/shared_folder/work/Synthesis/Results/Outputs/min_max"
set rcxt_dir  "/mnt/hgfs/shared_folder/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/tech/rcxt"
set strm_dir  "/mnt/hgfs/shared_folder/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/tech/strmout"
set stdcell_gds "/mnt/hgfs/shared_folder/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Back_End/gds/NangateOpenCellLibrary.gds"
set stage_dir "/tmp/transceiver_stage"

set design     transceiver
set cons_file  "${pnr_dir}/cons.tcl"

# ---- Target core utilization: change this value to run another density ----
set util       0.85
if {![string is double -strict $util] || $util <= 0.0 || $util > 0.93} {
    error "util in pnr.tcl must be a number in (0, 0.93] (got '$util')"
}
set io2core    5.0

# ---- Power plan ----
set pg_h_layer metal5
set pg_v_layer metal6
set pg_width   0.56
set pg_spacing 0.56
set pg_offset  0.8
set pg_pitch   8.0

# ---- Clock-tree synthesis ----
set cts_driver_cell        BUF_X16
set cts_driver_pin         Z
set cts_target_early_delay 0.0
set cts_target_skew        0.5
set cts_max_capacitance    300
set cts_max_fanout         30
set cts_max_transition     0.3
set cts_ndr_rule           my_route_rule
set cts_ndr_widths         {metal3 0.14 metal4 0.28 metal5 0.28}
set cts_ndr_spacings       {metal3 0.14 metal4 0.28 metal5 0.28}

# ---- Routing / finishing ----
set spare_lib_cells    {NOR2_X4 NAND2_X4}
set spare_num          1
set hold_fix_buffers   {BUF_X2 BUF_X1}
set io_hold_cell    BUF_X1
set filler_cells       {FILLCELL_X32 FILLCELL_X16 FILLCELL_X8 FILLCELL_X4 FILLCELL_X2 FILLCELL_X1}

# ------------------------------------------------------------------------------
# Helpers
# ------------------------------------------------------------------------------
proc safe {label script} {
    if {[catch {uplevel 1 $script} msg]} {
        puts "WARNING \[$label\]: $msg"
        return 0
    }
    return 1
}

proc slurp {path} {
    set fh [open $path r]; set d [read $fh]; close $fh
    return $d
}

proc rpt_match {path pattern default} {
    if {![file exists $path]} { return $default }
    if {[regexp -line -- $pattern [slurp $path] -> v]} { return $v }
    return $default
}

proc rpt_sum {path pattern} {
    if {![file exists $path]} { return -1 }
    set total 0
    foreach {full n} [regexp -all -inline -- $pattern [slurp $path]] {
        incr total $n
    }
    return $total
}

proc upsert_summary {file fmt args} {
    set row [format $fmt {*}$args]
    set lines {}
    if {[file exists $file]} {
        set fh [open $file r]
        set lines [split [string trimright [read $fh] "\n"] "\n"]
        close $fh
    }
    if {[llength $lines] < 2} {
        set lines [list \
            [format "%-18s %-7s %-7s %-10s %-10s %-10s %-6s %-6s %-6s %-9s %-10s %-10s %-8s" \
                Block Target ActUtil SetupWNS HoldWNS CellArea DRCs LVS PGfloat WireLen CoreArea ChipArea Status] \
            [string repeat "-" 130]]
    }
    set header [lrange $lines 0 1]
    set rows {}
    set key [lindex $row 0]
    foreach ln [lrange $lines 2 end] {
        if {[string trim $ln] eq ""} { continue }
        if {[lindex $ln 0] eq $key} { continue }
        lappend rows $ln
    }
    lappend rows $row
    set rows [lsort $rows]
    set fh [open $file w]
    puts $fh [join [concat $header $rows] "\n"]
    close $fh
}

proc add_io_hold_buffers {cell_name rpt_file} {
    set lc [get_lib_cells -quiet */$cell_name]
    if {[sizeof_collection $lc] == 0} {
        puts "WARNING \[io_hold_buffers\]: library cell $cell_name not found; skipped"
        return 0
    }
    set before [get_object_name [get_cells -hierarchical * -quiet]]
    set ports_col [remove_from_collection [get_ports *] [get_ports clk]]
    set ok 0
    set fail 0
    foreach_in_collection p $ports_col {
        set pn [get_object_name $p]
        if {[catch {insert_buffer -lib_cell $cell_name $p} msg]} {
            if {[catch {add_buffer -lib_cell $cell_name $p} msg2]} {
                puts "WARNING \[io_hold_buffers\]: $pn : $msg ; $msg2"
                incr fail
            } else {
                incr ok
            }
        } else {
            incr ok
        }
    }
    set after [get_object_name [get_cells -hierarchical * -quiet]]
    set newcells {}
    foreach n $after {
        if {[lsearch -exact $before $n] < 0} { lappend newcells $n }
    }
    if {[llength $newcells] > 0} {
        set_dont_touch [get_cells -quiet -hierarchical $newcells] true
    }
    puts "STAGE: input hold buffers cell=$cell_name inserted=$ok failed=$fail new_cells=[llength $newcells]"
    if {$rpt_file ne ""} {
        set fp [open $rpt_file w]
        puts $fp "IO hold buffers cell=$cell_name inserted=$ok failed=$fail new_cells=[llength $newcells]"
        foreach c $newcells { puts $fp $c }
        close $fp
    }
    return $ok
}

proc setup_corners_scenarios {sdc} {
    remove_scenarios -all; remove_modes -all; remove_corners -all
    create_mode func
    create_corner slow
    create_corner fast
    set_parasitic_parameters -corners slow -early_spec maxTLU -early_temperature -40 \
                             -late_spec maxTLU -late_temperature -40
    set_parasitic_parameters -corners fast -early_spec minTLU -early_temperature -40 \
                             -late_spec minTLU -late_temperature -40
    create_scenario -mode func -corner slow -name func_slow
    create_scenario -mode func -corner fast -name func_fast
    foreach s {func_slow func_fast} {
        current_scenario $s
        read_sdc $sdc
        safe propagated_clock { set_propagated_clock [get_clocks clk] }
    }
    current_scenario func_slow
    set_scenario_status {func_slow func_fast} -active true -setup true -hold true \
                        -leakage_power true -dynamic_power true
}

# ------------------------------------------------------------------------------
# 1. Library setup
# ------------------------------------------------------------------------------
set out_root "${pnr_dir}/output"
file delete -force $stage_dir
file mkdir $stage_dir "${pnr_dir}/reports" $out_root

file copy -force "${pnr_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm" "${stage_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm"
file copy -force "${pnr_dir}/NangateOpenCellLibrary_physical_only.ndm" "${stage_dir}/NangateOpenCellLibrary_physical_only.ndm"

create_lib -tech "${pnr_dir}/FreePDK45_10m_fixed.tf" \
           -ref_libs [list "${stage_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm" \
                           "${stage_dir}/NangateOpenCellLibrary_physical_only.ndm"] \
           "${stage_dir}/${design}_sweep.nlib"

read_parasitic_tech -tlup "${rcxt_dir}/FreePDK45_10m_Cmax.tlup" -layermap "${rcxt_dir}/FreePDK45_10m.map" -name maxTLU
read_parasitic_tech -tlup "${rcxt_dir}/FreePDK45_10m_Cmin.tlup" -layermap "${rcxt_dir}/FreePDK45_10m.map" -name minTLU

set summary "${pnr_dir}/utilization_summary.txt"
if {![file exists $summary]} {
    set fp [open $summary w]
    puts $fp [format "%-18s %-7s %-7s %-10s %-10s %-10s %-6s %-6s %-6s %-9s %-10s %-10s %-8s" \
        Block Target ActUtil SetupWNS HoldWNS CellArea DRCs LVS PGfloat WireLen CoreArea ChipArea Status]
    puts $fp [string repeat "-" 130]
    close $fp
}

# ------------------------------------------------------------------------------
# 2. One implementation run
# ------------------------------------------------------------------------------
proc run_util {util} {
    global design syn_dir pnr_dir out_root strm_dir stdcell_gds cons_file summary io2core
    global pg_h_layer pg_v_layer pg_width pg_spacing pg_offset pg_pitch
    global cts_driver_cell cts_driver_pin cts_target_early_delay cts_target_skew
    global cts_max_capacitance cts_max_fanout cts_max_transition cts_ndr_rule
    global cts_ndr_widths cts_ndr_spacings
    global spare_lib_cells spare_num hold_fix_buffers io_hold_cell filler_cells stage_dir

    set tag     [format "u%03d" [expr {int(round($util * 100))}]]
    set blk     "${design}_${tag}"
    set rpt     "${pnr_dir}/reports/${blk}"
    set out     "${out_root}/${blk}"
    file mkdir $rpt $out

    # ---- 2.1 Design setup ----------------------------------------------------
    read_verilog -top $design "${syn_dir}/${design}.v"
    copy_block -from_block $design -to_block $blk
    current_block $blk
    remove_blocks -force $design
    link_block

    setup_corners_scenarios $cons_file

    set_attribute [get_layers {metal1 metal3 metal5 metal7 metal9}]  routing_direction horizontal
    set_attribute [get_layers {metal2 metal4 metal6 metal8 metal10}] routing_direction vertical
    set_ignored_layers -min_routing_layer metal1 -max_routing_layer metal5
    set_app_options -name route.common.global_max_layer_mode -value hard
    safe init_ignored_layers { report_ignored_layers > "${rpt}/00_ignored_layers.rpt" }

    safe io_hold_buffers { add_io_hold_buffers $io_hold_cell "${rpt}/00_io_hold_buffers.rpt" }

    report_timing > "${rpt}/00_imported_setup.rpt"
    report_timing -delay_type min > "${rpt}/00_imported_hold.rpt"
    save_block -as ${blk}_1_imported

    # ---- 2.2 Floorplan -------------------------------------------------------
    initialize_floorplan -core_utilization $util \
        -core_offset [list $io2core $io2core $io2core $io2core]
    place_pins -self
    report_utilization > "${rpt}/01_floorplan_utilization.rpt"
    set fp_util [rpt_match "${rpt}/01_floorplan_utilization.rpt" {Utilization Ratio:\s*([0-9.]+)} "N/A"]
    if {$fp_util ne "N/A" && $fp_util > 0.93} {
        error "floorplan utilization $fp_util exceeds safe limit 0.93 (would over-utilize after CTS / risk ICC2 crash)"
    }
    save_block -as ${blk}_2_fp

    # ---- 2.3 Power network ---------------------------------------------------
    safe create_nets {
        create_net -power VDD
        create_net -ground VSS
    }
    connect_pg_net -net VDD [get_pins -quiet -hierarchical "*/VDD"]
    connect_pg_net -net VSS [get_pins -quiet -hierarchical "*/VSS"]
    connect_pg_net -automatic

    safe power_plan {
        create_pg_ring_pattern ring_pat \
            -horizontal_layer $pg_h_layer -horizontal_width $pg_width -horizontal_spacing $pg_spacing \
            -vertical_layer   $pg_v_layer -vertical_width   $pg_width -vertical_spacing   $pg_spacing
        set_pg_strategy core_ring -core \
            -pattern [list [list name: ring_pat] [list nets: {VDD VSS}] [list offset: [list $pg_offset $pg_offset]]]

        create_pg_mesh_pattern mesh_pat -layers [list \
            [list [list vertical_layer: $pg_v_layer] [list width: $pg_width] [list spacing: minimum] [list pitch: $pg_pitch]]]
        set_pg_strategy core_mesh -core \
            -pattern [list [list name: mesh_pat] [list nets: {VDD VSS}]] \
            -extension {{stop: design_boundary_and_generate_pin}}

        create_pg_std_cell_conn_pattern rail_pat -layers {metal1}
        set_pg_strategy std_rails -core \
            -pattern [list [list name: rail_pat] [list nets: {VDD VSS}]]

        compile_pg -strategies {core_ring core_mesh std_rails}
    }
    safe tap_cells {
        set tap [get_lib_cells -quiet */TAP*]
        if {[sizeof_collection $tap] > 0} {
            create_tap_cells -lib_cell [get_object_name $tap] -distance 30 -pattern stagger -prefix TAP
        } else {
            puts "STAGE: no TAP* cell in NangateOpenCellLibrary; tap array skipped"
        }
    }
    connect_pg_net -automatic
    safe pg_initial { check_pg_connectivity > "${rpt}/02_pg_initial.rpt" }
    safe pg_initial_drc { check_pg_drc > "${rpt}/02_pg_drc_initial.rpt" }
    save_block -as ${blk}_3_power

    # ---- 2.4 Placement -------------------------------------------------------
    safe place_ignored_layers { report_ignored_layers > "${rpt}/03_ignored_layers.rpt" }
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
    save_block -as ${blk}_4_placed

    # ---- 2.5 CTS -------------------------------------------------------------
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
    save_block -as ${blk}_5_cts_initial

    clock_opt -from final_opto -to final_opto
    connect_pg_net -automatic
    save_block -as ${blk}_5_cts

    # ---- 2.6 Routing ---------------------------------------------------------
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

    # Hold-fix ECO generated by pt_pnr.tcl (mode "eco"); skipped if the file is absent
    safe hold_eco {
        set eco_file "${out}/hold_fix.tcl"
        if {[file exists $eco_file]} {
            puts "STAGE: applying PrimeTime hold ECO $eco_file"
            source $eco_file
            connect_pg_net -automatic
            legalize_placement
            route_eco
            connect_pg_net -automatic
        } else {
            puts "STAGE: no hold ECO file ($eco_file); skipped"
        }
    }

    check_routes > "${rpt}/05_routing_drc.rpt"
    safe route_lvs { check_lvs -max_errors 0 > "${rpt}/05_routing_lvs.rpt" }
    check_legality -verbose > "${rpt}/05_routing_legality.rpt"
    safe route_congestion { report_congestion > "${rpt}/05_routing_congestion.rpt" }
    report_qor > "${rpt}/05_routing_qor.rpt"
    report_timing -delay_type max -max_paths 10 -significant_digits 4 > "${rpt}/05_routing_setup.rpt"
    report_timing -delay_type min -max_paths 10 -significant_digits 4 > "${rpt}/05_routing_hold.rpt"
    report_power > "${rpt}/05_routing_power.rpt"
    save_block -as ${blk}_6_routed

    # ---- 2.7 Finishing -------------------------------------------------------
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
    save_block -as ${blk}_7_finished

    # ---- 2.8 Verification and final reports ----------------------------------
    check_routes   > "${rpt}/06_finish_drc.rpt"
    safe finish_pg  { check_pg_connectivity > "${rpt}/06_finish_pg.rpt" }
    safe finish_pg_drc { check_pg_drc > "${rpt}/06_finish_pg_drc.rpt" }
    safe finish_lvs { check_lvs -max_errors 0 > "${rpt}/06_finish_lvs.rpt" }
    check_legality -verbose > "${rpt}/06_finish_legality.rpt"

    report_qor                    > "${rpt}/qor.rpt"
    report_timing -delay_type max -max_paths 10 -significant_digits 4 > "${rpt}/setup.rpt"
    report_timing -delay_type min -max_paths 10 -significant_digits 4 > "${rpt}/hold.rpt"
    report_constraints -all_violators > "${rpt}/violations.rpt"
    report_design                 > "${rpt}/design.rpt"
    safe design_physical { report_design -physical > "${rpt}/design_physical.rpt" }
    report_power                  > "${rpt}/power.rpt"
    report_utilization            > "${rpt}/utilization.rpt"
    safe finish_congestion { report_congestion > "${rpt}/congestion.rpt" }
    save_block -as ${blk}_7_signoff_final

    # ---- 2.9 Extraction and export -------------------------------------------
    safe name_rules { change_names -rules verilog -hierarchy }
    safe spef {
        write_parasitics -format spef -corner slow -output "${out}/${design}.spef.max"
        write_parasitics -format spef -corner fast -output "${out}/${design}.spef.min"
    }
    safe netlist_pg   { write_verilog -include {pg_netlist} "${out}/${design}_icc.v" }
    safe netlist_nopg { write_verilog "${out}/${design}_icc_nopg.v" }
    safe sdc_out      { write_sdc -output "${out}/${design}.sdc" }
    safe def_out      { write_def "${out}/${design}.def" }
    safe gds_out {
        set local_gds "${stage_dir}/NangateOpenCellLibrary.gds"
        set local_out "${stage_dir}/${design}.gds"
        file copy -force $stdcell_gds $local_gds
        set old_pwd [pwd]
        cd $stage_dir
        set gds_rc [catch {
            write_gds -design $blk -layer_map "${strm_dir}/FreePDK45_10m_gdsout.map" \
                      -lib_cell_view frame -merge_files [list $local_gds] \
                      $local_out
        } gds_msg]
        cd $old_pwd
        if {$gds_rc} { error $gds_msg }
        file copy -force $local_out "${out}/${design}.gds"
    }

    # ---- 2.10 Summary row ----------------------------------------------------
    set s_raw [get_attribute [get_timing_paths -delay_type max] slack]
    set h_raw [get_attribute [get_timing_paths -delay_type min] slack]
    set wns_s [expr {$s_raw eq "" ? "N/A" : [format "%.4f" $s_raw]}]
    set wns_h [expr {$h_raw eq "" ? "N/A" : [format "%.4f" $h_raw]}]

    set cell_area "N/A"; set core_area "N/A"; set actual "N/A"
    safe areas {
        set std [get_flat_cells -filter "is_physical_only==false"]
        set cell_area [expr [join [get_attribute $std area] "+"]]
        set core_area [get_attribute [get_core_area] area]
        set actual    [format "%.2f%%" [expr {100.0 * $cell_area / $core_area}]]
        set cell_area [format "%.2f" $cell_area]
        set core_area [format "%.1f" $core_area]
    }
    set drcs  [rpt_match "${rpt}/06_finish_drc.rpt" {Total number of DRCs = ([0-9]+)} "N/A"]
    set lvs_s [rpt_match "${rpt}/06_finish_lvs.rpt" {Total number of short violations is ([0-9]+)} "N/A"]
    set lvs_o [rpt_match "${rpt}/06_finish_lvs.rpt" {Total number of open nets is ([0-9]+)} "N/A"]
    set lvs_txt "${lvs_o}/${lvs_s}"
    set pg_float [rpt_sum  "${rpt}/06_finish_pg.rpt" {Number of floating [A-Za-z/ ]+: ([0-9]+)}]
    if {$pg_float < 0} { set pg_float "N/A" }
    set pgdrc_txt [rpt_match "${rpt}/06_finish_pg_drc.rpt" {(No errors found)} "N/A"]
    set pgdrc_ok [expr {$pgdrc_txt eq "No errors found"}]
    set wlen  [rpt_match "${rpt}/06_finish_drc.rpt" {Total Routed Wire Length = +([0-9.]+)} "N/A"]
    set chip_area [rpt_match "${rpt}/design.rpt" {Chip Area\s*:\s*([0-9.]+)} "N/A"]

    set status [expr {($drcs eq "0" && $lvs_o eq "0" && $lvs_s eq "0" && \
                      $pg_float eq "0" && $pgdrc_ok && \
                      $wns_s ne "N/A" && $s_raw >= 0 && $h_raw >= 0) ? "PASS" : "CHECK"}]
    upsert_summary $summary "%-18s %-7.2f %-7s %-10s %-10s %-10s %-6s %-6s %-6s %-9s %-10s %-10s %-8s" \
        $blk $util $actual $wns_s $wns_h $cell_area $drcs $lvs_txt $pg_float $wlen $core_area $chip_area $status
}

# ------------------------------------------------------------------------------
# 3. Run the single utilization (a failure is recorded in the summary, not fatal)
# ------------------------------------------------------------------------------
set tag [format "u%03d" [expr {int(round($util * 100))}]]
puts "================ RUNNING ${design}_${tag} (target $util) ================"
if {[catch {run_util $util} err]} {
    puts "ERROR in ${design}_${tag}: $err"
    upsert_summary $summary "%-18s %-7.2f %s" "${design}_${tag}" $util "FAILED: $err"
    catch {save_lib}
}

# ------------------------------------------------------------------------------
# 4. Wrap up
# ------------------------------------------------------------------------------
catch {save_lib}
close_lib

catch {file delete -force "${pnr_dir}/${design}_sweep_nlib.tar.gz"}
if {[catch {exec tar -czf "${pnr_dir}/${design}_sweep_nlib.tar.gz" \
        -C $stage_dir ${design}_sweep.nlib} msg]} {
    puts "WARNING: archive failed: $msg (library remains in $stage_dir)"
}
puts "Summary: $summary"
puts [slurp $summary]
exit