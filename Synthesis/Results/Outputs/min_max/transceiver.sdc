###################################################################

# Created by write_sdc on Tue Dec 25 09:50:35 2018

###################################################################
set sdc_version 1.9

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current mA
set_operating_conditions -analysis_type bc_wc -max slow -max_library           \
NangateOpenCellLibrary_ss0p95v125c\
                         -min low_temp -min_library                            \
NangateOpenCellLibrary_ff1p25vn40c
set_max_area 0
create_clock [get_ports clk]  -period 4  -waveform {0 2}
set_clock_uncertainty -setup 0.35  [get_clocks clk]
