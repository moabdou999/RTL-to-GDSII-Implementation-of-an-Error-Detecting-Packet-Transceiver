set design transceiver

# Choose one corner
set corner ss0p95v125c      
#set corner ss0p95v125c    hslack  0.25  setslack  0.48
#set corner ss0p95vn40c    hslack  0.09  setslack  2.67
#set corner tt1p1v25c      hslack  0.1   setslack  2.59
#set corner ff1p25v0c      hslack  0.07  setslack  2.93 
#set corner ff1p25vn40c    hslack  0.06  setslack  3.04

set_app_var search_path "/home/ahesham/Desktop/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

set_app_var link_library "* NangateOpenCellLibrary_${corner}.db"
set_app_var target_library "NangateOpenCellLibrary_${corner}.db"

sh rm -rf work
sh mkdir -p work
sh mkdir -p report
sh mkdir -p output
define_design_lib work -path ./work


analyze -library work -format verilog {./rtl/tx.v ./rtl/rx_parity_checker.v ./rtl/rx.v ./rtl/transceiver.v}

elaborate $design -lib work
current_design
check_design

create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]
set_input_delay -min 0 -max 2 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -min 0 -max 2 -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty -setup 0.35 [get_clocks]
set_max_area 0
report_clock
check_timing

report_lib NangateOpenCellLibrary_ss0p95vn40c
report_design

#source ./cons/cons.tcl
link
#compile -map_effort medium
compile -map_effort medium

#set_fix_hold [get_clocks clk]
#compile -incremental_mapping -only_hold_time

report_area > ./report/synth_area.rpt
report_cell > ./report/synth_cells.rpt
report_qor  > ./report/synth_qor.rpt
report_resources > ./report/synth_resources.rpt
report_timing -max_paths 10 > ./report/synth_timing.rpt
report_timing -delay_type min > ./report/synth_timing_hold.rpt
report_power > ./report/synth_power.rpt
report_clock_gating > ./report/synth_clk_gating.rpt

write_sdc output/${design}.sdc

define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri     true
set verilogout_equation  false

write -hierarchy -format verilog -output output/${design}.v
write -f ddc -hierarchy -output output/${design}.ddc
write_sdf output/${design}.sdf

#gui_start
#exit