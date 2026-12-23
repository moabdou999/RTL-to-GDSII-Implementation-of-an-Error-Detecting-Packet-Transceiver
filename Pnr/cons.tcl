# transceiver timing constraints
# 4 ns clock (250 MHz), 2 ns max input/output delay, 0.35 ns setup uncertainty.
# Minimum I/O delays follow the reference project report so hold/removal checks
# model interface timing instead of 0 ns minimum delay:
#   data inputs -min 0.1 ns, reset rst_n -min 0.9 ns, outputs -min -0.04 ns.
# Compatible with ICC2 (read_sdc/source) and PrimeTime (source).
create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]
set data_inputs [get_ports {tx_start tx_data[*]}]
set_input_delay -max 2 -clock [get_clocks clk] $data_inputs
set_input_delay -min 0.1 -clock [get_clocks clk] $data_inputs
set_input_delay -max 2 -clock [get_clocks clk] [get_ports rst_n]
set_input_delay -min 0.9 -clock [get_clocks clk] [get_ports rst_n]
set_output_delay -max 2 -clock [get_clocks clk] [all_outputs]
set_output_delay -min -0.04 -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty -setup 0.35 [get_clocks clk]
