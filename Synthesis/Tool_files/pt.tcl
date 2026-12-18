set design transceiver

# Choose one corner
set corner ff1p25v0c
#set corner ss0p95v125c    hslack  0.25  setslack  0.61
#set corner ss0p95vn40c    hslack  0.09  setslack  2.72
#set corner tt1p1v25c      hslack  0.1   setslack  2.63
#set corner ff1p25v0c      hslack  0.07  setslack  2.97 
#set corner ff1p25vn40c    hslack  0.06  setslack  3.08

# cd /home/ahesham/Asic_Proj

set_app_var search_path "/home/ahesham/Desktop/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

set_app_var target_library "NangateOpenCellLibrary_${corner}.db"
set_app_var link_library "* NangateOpenCellLibrary_${corner}.db"

read_verilog ./output/${design}.v
current_design ${design}
link
read_sdc ./output/${design}.sdc
update_timing

sh mkdir -p report_pt

report_timing
report_timing -delay_type min

report_timing -delay_type max -max_paths 10 -significant_digits 4 > ./report_pt/setup_${corner}.rpt
report_timing -delay_type min -max_paths 10 -significant_digits 4 > ./report_pt/hold_${corner}.rpt
report_constraint -all_violators > ./report_pt/violations_${corner}.rpt

write_sdf ./output/${design}_${corner}.sdf