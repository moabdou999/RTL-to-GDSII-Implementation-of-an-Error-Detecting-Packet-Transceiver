###################################################################

# Created by write_sdc on Tue Dec 11 06:54:46 2018

###################################################################
set sdc_version 1.9

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current mA
set_max_area 0
create_clock [get_ports clk]  -period 4  -waveform {0 2}
set_clock_uncertainty -setup 0.35  [get_clocks clk]
