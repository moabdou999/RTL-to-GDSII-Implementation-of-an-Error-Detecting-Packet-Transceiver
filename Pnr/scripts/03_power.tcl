# 03_power.tcl - Stage 3: Power network.
# Run: icc2_shell -f scripts/03_power.tcl | tee logs/03_power.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 03 power: ${blk} ===="

stage_load ${blk}_2_fp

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

stage_save ${blk}_3_power
