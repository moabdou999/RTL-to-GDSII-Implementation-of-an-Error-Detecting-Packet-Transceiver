################################################################################
#
# Design name:  transceiver_u085
#
# Created by icc2 write_sdc on Wed Dec 23 11:36:40 2026
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current mA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 0.001
# power_unit              : 1e-09
################################################################################


# Mode: func
# Corner: slow
# Scenario: func_slow

# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 7
create_clock -name clk -period 4 -waveform {0 2} [get_ports {clk}]
set_propagated_clock [get_clocks {clk}]
# Set latency for io paths.
# -origin user
set_clock_latency 0.00523129 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_clock_uncertainty -setup 0.35 [get_clocks {clk}]
# /mnt/hgfs/shared_folder/work/Pnr/pnr.tcl, line 505
set_driving_cell -lib_cell BUF_X16 -pin Z [get_ports {clk}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 11; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 12
set_input_delay -clock [get_clocks {clk}] -min 0.9 [get_ports {rst_n}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {rst_n}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_start}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_start}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[10]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[10]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[9]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[9]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[8]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[8]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[7]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[7]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[6]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[6]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[5]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[5]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[4]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[4]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[3]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[3]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[2]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[2]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[1]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[1]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 9; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 10
set_input_delay -clock [get_clocks {clk}] -min 0.1 [get_ports {tx_data[0]}]
set_input_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_data[0]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {tx_busy}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {tx_busy}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[10]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[10]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[9]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[9]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[8]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[8]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[7]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[7]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[6]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[6]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[5]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[5]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[4]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[4]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[3]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[3]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[2]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[2]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[1]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[1]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_data[0]}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_data[0]}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_valid}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_valid}]
# /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 13; \
#   /mnt/hgfs/shared_folder/work/Pnr/cons.tcl, line 14
set_output_delay -clock [get_clocks {clk}] -min -0.04 [get_ports {rx_error}]
set_output_delay -clock [get_clocks {clk}] -max 2 [get_ports {rx_error}]
set_max_transition 0.3 [get_clocks {clk}] -clock_path
