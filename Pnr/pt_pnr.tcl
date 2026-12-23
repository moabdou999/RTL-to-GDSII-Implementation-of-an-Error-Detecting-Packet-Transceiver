# ==============================================================================
# pt_pnr.tcl - Multi-corner post-layout STA (and hold-ECO generator) for transceiver
#
# Layouts analyzed (written by pnr.tcl): utilizations 0.85, 0.70, 0.50
#   output/transceiver_u<NNN>/transceiver_icc_nopg.v
#   output/transceiver_u<NNN>/transceiver.spef.max*  /  transceiver.spef.min*
# <NNN> = round(util*100) with %03d  (0.85 -> u085, 0.70 -> u070, 0.50 -> u050)
# Constraints come from cons.tcl in the Pnr folder.
#
# Two modes (set "mode" below):
#   check : STA at SS125, SSn40, TT, FF, FFn40 (max and min SPEF) -> pt_reports/
#           pt_summary.txt (SetupWNS HoldAllWNS HoldClkWNS ResetRemWNS)
#   eco   : at SS125 (worst hold corner, min SPEF) run fix_eco_timing -type hold and
#           write output/transceiver_u<NNN>/hold_fix.tcl. Needs PrimeTime-ECO license.
#           pnr.tcl sources hold_fix.tcl on its next run.
#
# Typical sequence:  1) pnr.tcl for each util  2) mode=eco  3) pnr.tcl again for each
#                    util (applies the ECO)    4) mode=check
#
# Run (Linux VM):  cd /mnt/hgfs/shared_folder/work/Pnr
#                  pt_shell -f pt_pnr.tcl | tee pt_pnr.log
#
# Tool note: pt_shell prints "Error: Library Compiler executable path is not set.
# (PT-063)" if SYNOPSYS_LC_ROOT is unset; libraries here are precompiled .db files, so
# exporting SYNOPSYS_LC_ROOT=$HOME/lc_stub (stub dir with executable bin/lc_shell)
# silences it.
# ==============================================================================

set mode  check        ;# check | eco

set design    transceiver
set pnr_dir   "/mnt/hgfs/shared_folder/work/Pnr"
set sc_dir    "/mnt/hgfs/shared_folder/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
set cons_file "$pnr_dir/cons.tcl"
set out_root  "$pnr_dir/output"
set rpt_dir   "$pnr_dir/pt_reports"
file mkdir $rpt_dir

set util_list {0.85 0.70 0.50}

# hold-ECO settings
set eco_lib      NangateOpenCellLibrary_ss0p95v125c.db
set eco_opcond   slow
set eco_buffers  {BUF_X1 BUF_X2}
set eco_hold_margin 0.02

# corner tag, liberty DB, operating condition
set corner_libs {
    SS125 NangateOpenCellLibrary_ss0p95v125c.db slow
    SSn40 NangateOpenCellLibrary_ss0p95vn40c.db worst_low
    TT    NangateOpenCellLibrary_tt1p1v25c.db   typical
    FF    NangateOpenCellLibrary_ff1p25v0c.db   fast
    FFn40 NangateOpenCellLibrary_ff1p25vn40c.db low_temp
}

if {$mode ne "check" && $mode ne "eco"} { error "mode must be check or eco (got '$mode')" }

# layouts to analyze: {tag netlist spef_max spef_min}
set layouts {}
foreach util $util_list {
    set tag [format "u%03d" [expr {int(round($util * 100))}]]
    set d   "$out_root/${design}_${tag}"
    set net "$d/${design}_icc_nopg.v"
    set smax [lindex [glob -nocomplain "$d/${design}.spef.max*"] 0]
    set smin [lindex [glob -nocomplain "$d/${design}.spef.min*"] 0]
    if {[file exists $net] && $smax ne "" && $smin ne ""} {
        lappend layouts [list $tag $net $smax $smin $d]
    } else {
        puts "SKIP $tag: missing export files in $d"
    }
}
if {[llength $layouts] == 0} {
    puts "ERROR: no layouts found to analyze; run icc2_shell -f pnr.tcl first"
    exit
}

proc logical_netlist {netlist} {
    set dst "/tmp/[file tail $netlist]"
    set fi [open $netlist r]
    set fo [open $dst w]
    set stripped 0
    while {[gets $fi line] >= 0} {
        if {[regexp {^\s*(TAP|FILLCELL_[A-Za-z0-9_]+)\s+\S+\s*\(\s*\)\s*;} $line]} {
            incr stripped
            continue
        }
        puts $fo $line
    }
    close $fi
    close $fo
    puts "STAGE: stripped $stripped physical-only TAP/FILLCELL instances from [file tail $netlist]"
    return $dst
}

proc load_layout {design netlist spef lib opcond sc_dir cons_file} {
    if {[sizeof_collection [get_designs -quiet *]] > 0} { remove_design -all }
    set ::search_path    [list . $sc_dir]
    set ::target_library [list $lib]
    set ::link_library   [list * $lib]
    read_verilog [logical_netlist $netlist]
    current_design $design
    link_design
    set_operating_conditions $opcond
    read_parasitics -format spef $spef
    source $cons_file
    set_propagated_clock [all_clocks]
}

# ------------------------------------------------------------------------------
# mode eco: generate hold_fix.tcl at SS125
# ------------------------------------------------------------------------------
if {$mode eq "eco"} {
    foreach lay $layouts {
        lassign $lay point netlist spef_max spef_min d
        puts "==== $point : hold ECO @ SS125 ===="
        load_layout $design $netlist $spef_min $eco_lib $eco_opcond $sc_dir $cons_file
        report_timing -delay_type min -max_paths 5 -slack_lesser_than 1000 > "$rpt_dir/${point}_eco_before_hold.rpt"
        if {[catch {fix_eco_timing -type hold -buffer_list $eco_buffers \
                    -hold_margin $eco_hold_margin -verbose} msg]} {
            puts "ERROR $point: fix_eco_timing failed: $msg"
            puts "      (PrimeTime-ECO license missing?)"
            continue
        }
        report_timing -delay_type min -max_paths 5 -slack_lesser_than 1000 > "$rpt_dir/${point}_eco_after_hold.rpt"
        report_timing -delay_type max -max_paths 5 -slack_lesser_than 1000 > "$rpt_dir/${point}_eco_after_setup.rpt"
        report_constraint -all_violators                                   > "$rpt_dir/${point}_eco_after_violators.rpt"
        write_changes -format icc2tcl -output "$d/hold_fix.tcl"
        puts "WROTE $d/hold_fix.tcl"
    }
    exit
}

# ------------------------------------------------------------------------------
# mode check: multi-corner STA
# ------------------------------------------------------------------------------
set sum_fp [open "$rpt_dir/pt_summary.txt" w]
puts $sum_fp [format "%-6s %-6s %-5s %-10s %-11s %-11s %-11s %-11s" Point Corner Mode OpCond SetupWNS HoldAllWNS HoldClkWNS ResetRemWNS]
puts $sum_fp [string repeat "-" 88]

foreach lay $layouts {
    lassign $lay point netlist spef_max spef_min d
    puts "==== $point ===="
    foreach {ctag lib opcond} $corner_libs {
        foreach {mode_t spef} [list max $spef_max min $spef_min] {
            set base "$rpt_dir/${point}_${ctag}_${mode_t}"

            load_layout $design $netlist $spef $lib $opcond $sc_dir $cons_file

            check_timing -verbose > "${base}_check_timing.rpt"
            report_timing -delay_type max -max_paths 10 -slack_lesser_than 1000 > "${base}_setup.rpt"
            report_timing -delay_type min -max_paths 10 -slack_lesser_than 1000 > "${base}_hold.rpt"
            report_timing -delay_type min -group clk -max_paths 10 -slack_lesser_than 1000 > "${base}_hold_clk.rpt"
            report_timing -delay_type min -from [get_ports rst_n] -max_paths 5 -slack_lesser_than 1000 > "${base}_reset_removal.rpt"
            report_timing -delay_type max -from [get_ports rst_n] -max_paths 5 -slack_lesser_than 1000 > "${base}_reset_recovery.rpt"
            report_constraint -all_violators > "${base}_violators.rpt"

            set sp "N/A"; set hp "N/A"; set hc "N/A"; set hr "N/A"
            if {![catch {get_attribute [get_timing_paths -delay_type max -max_paths 1] slack} v]} { set sp $v }
            if {![catch {get_attribute [get_timing_paths -delay_type min -max_paths 1] slack} v]} { set hp $v }
            if {![catch {get_attribute [get_timing_paths -delay_type min -group clk -max_paths 1] slack} v]} { set hc $v }
            if {![catch {get_attribute [get_timing_paths -delay_type min -from [get_ports rst_n] -max_paths 1] slack} v]} { set hr $v }
            puts $sum_fp [format "%-6s %-6s %-5s %-10s %-11s %-11s %-11s %-11s" \
                $point $ctag $mode_t $opcond $sp $hp $hc $hr]
            flush $sum_fp
            puts "DONE $point $ctag $mode_t  setup=$sp hold_all=$hp clk_hold=$hc reset_rem=$hr"
        }
    }
}

puts $sum_fp [string repeat "-" 88]
close $sum_fp
exit