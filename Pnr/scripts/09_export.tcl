# 09_export.tcl - Stage 9: Extraction, layout export and summary row.
# Run: icc2_shell -f scripts/09_export.tcl | tee logs/09_export.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 09 export: ${blk} ===="

stage_load ${blk}_7_signoff_final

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

upsert_summary_row $blk "%-18s %-7.2f %-7s %-10s %-10s %-10s %-6s %-6s %-6s %-9s %-10s %-10s %-8s" \
    $blk $util $actual $wns_s $wns_h $cell_area $drcs $lvs_txt $pg_float $wlen $core_area $chip_area $status

puts "STAGE DONE: exported files for $blk to $out"
puts [slurp $summary]
catch {close_lib}
