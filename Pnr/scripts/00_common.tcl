# 00_common.tcl - shared settings and helper procedures for transceiver ICC2 stage scripts.

set script_dir [file dirname [file normalize [info script]]]
set pnr_dir    [file dirname $script_dir]
set work_dir   [file dirname $pnr_dir]
set shared_dir [file dirname $work_dir]

set syn_dir  [file join $work_dir Synthesis Results Outputs min_max]
set sc_base [file join $shared_dir standard_cell_libraries NangateOpenCellLibrary_PDKv1_3_v2010_12]
if {![file isdirectory $sc_base] &&
    [file isdirectory "/mnt/hgfs/shared_folder/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"]} {
    set sc_base "/mnt/hgfs/shared_folder/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"
}
set rcxt_dir [file join $sc_base tech rcxt]
set strm_dir [file join $sc_base tech strmout]
set stdcell_gds [file join $sc_base lib Back_End gds NangateOpenCellLibrary.gds]
set stage_dir "/tmp/transceiver_stage"

set design     transceiver
set cons_file  [file join $pnr_dir cons.tcl]

# ---- Target core utilization: change this value to run another density ----
set util       0.85
if {![string is double -strict $util] || $util <= 0.0 || $util > 0.93} {
    error "util in scripts/00_common.tcl must be a number in (0, 0.93] (got '$util')"
}

set tag        [format "u%03d" [expr {int(round($util * 100))}]]
set blk        "${design}_${tag}"
set io2core    5.0
set out_root   [file join $pnr_dir output]
set rpt        [file join $pnr_dir reports $blk]
set out        [file join $out_root $blk]
set summary    [file join $pnr_dir utilization_summary.txt]
set nlib_name  "${design}_sweep.nlib"
set nlib_path  [file join $stage_dir $nlib_name]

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

# ---- Helper procedures ----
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

proc summary_header {} {
    global summary
    set fp [open $summary w]
    puts $fp [format "%-18s %-7s %-7s %-10s %-10s %-10s %-6s %-6s %-6s %-9s %-10s %-10s %-8s" \
        Block Target ActUtil SetupWNS HoldWNS CellArea DRCs LVS PGfloat WireLen CoreArea ChipArea Status]
    puts $fp [string repeat "-" 130]
    close $fp
}

proc ensure_summary {} {
    global summary
    if {![file exists $summary]} { summary_header }
}

proc upsert_summary_row {block fmt args} {
    global summary
    ensure_summary
    set fp [open $summary r]
    set content [read $fp]
    close $fp
    set lines [split $content "\n"]
    set header [lrange $lines 0 1]
    set rows {}
    foreach ln [lrange $lines 2 end] {
        if {[string trim $ln] eq ""} { continue }
        if {[lindex [split [string trim $ln]] 0] eq $block} { continue }
        lappend rows $ln
    }
    lappend rows [format $fmt {*}$args]
    set rows [lsort $rows]
    set fp [open $summary w]
    puts $fp [join [concat $header $rows] "\n"]
    close $fp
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

proc stage_load {block_name} {
    global nlib_path
    if {![file isdirectory $nlib_path]} {
        error "NDM library not found: $nlib_path -- run scripts/01_init.tcl first"
    }
    if {[catch {open_lib $nlib_path} msg]} {
        error "Could not open NDM library $nlib_path: $msg"
    }
    if {[sizeof_collection [get_blocks -all -quiet $block_name]] == 0} {
        catch {close_lib}
        error "Checkpoint $block_name not found in $nlib_path -- run the preceding stage first"
    }
    open_block $block_name
    current_block $block_name
    link_block
    puts "STAGE: loaded checkpoint $block_name from $nlib_path"
}

proc checkpoint {name} {
    if {[sizeof_collection [get_blocks -all -quiet $name]] > 0} {
        puts "STAGE: replacing existing checkpoint $name"
        remove_blocks -force $name
    }
    save_block -as $name
}

proc stage_save {target_block} {
    global nlib_path
    checkpoint $target_block
    save_lib
    close_lib
    puts "STAGE DONE: saved checkpoint $target_block in $nlib_path"
}
