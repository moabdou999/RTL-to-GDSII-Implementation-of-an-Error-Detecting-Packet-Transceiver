# 01_init.tcl - Stage 1: Design setup.
# Run: icc2_shell -f scripts/01_init.tcl | tee logs/01_init.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 01 init: ${blk} (target utilization $util) ===="

foreach path [list "${syn_dir}/${design}.v" "$cons_file" \
                   "${pnr_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm" \
                   "${pnr_dir}/NangateOpenCellLibrary_physical_only.ndm" \
                   "${pnr_dir}/FreePDK45_10m_fixed.tf"] {
    if {![file exists $path]} { error "Missing required input: $path" }
}

puts "STAGE: creating fresh NDM library $nlib_path (target utilization $util)"
file delete -force $stage_dir
file mkdir $stage_dir "${pnr_dir}/reports" $out_root
file copy -force "${pnr_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm" "${stage_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm"
file copy -force "${pnr_dir}/NangateOpenCellLibrary_physical_only.ndm" "${stage_dir}/NangateOpenCellLibrary_physical_only.ndm"

create_lib -tech "${pnr_dir}/FreePDK45_10m_fixed.tf" \
           -ref_libs [list "${stage_dir}/NangateOpenCellLibrary_ss0p95vn40c.ndm" \
                           "${stage_dir}/NangateOpenCellLibrary_physical_only.ndm"] \
           $nlib_path

read_parasitic_tech -tlup "${rcxt_dir}/FreePDK45_10m_Cmax.tlup" -layermap "${rcxt_dir}/FreePDK45_10m.map" -name maxTLU
read_parasitic_tech -tlup "${rcxt_dir}/FreePDK45_10m_Cmin.tlup" -layermap "${rcxt_dir}/FreePDK45_10m.map" -name minTLU

summary_header

read_verilog -top $design "${syn_dir}/${design}.v"
copy_block -from_block $design -to_block $blk
current_block $blk
remove_blocks -force $design
link_block

setup_corners_scenarios $cons_file

safe io_hold_buffers { add_io_hold_buffers $io_hold_cell "${rpt}/00_io_hold_buffers.rpt" }

set_attribute [get_layers {metal1 metal3 metal5 metal7 metal9}]  routing_direction horizontal
set_attribute [get_layers {metal2 metal4 metal6 metal8 metal10}] routing_direction vertical
set_ignored_layers -min_routing_layer metal1 -max_routing_layer metal5
set_app_options -name route.common.global_max_layer_mode -value hard
safe ignored_layers { report_ignored_layers > "${rpt}/00_ignored_layers.rpt" }

report_timing > "${rpt}/00_imported_setup.rpt"
report_timing -delay_type min > "${rpt}/00_imported_hold.rpt"

stage_save ${blk}_1_imported
