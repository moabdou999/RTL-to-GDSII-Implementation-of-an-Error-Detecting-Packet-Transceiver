
if {![file exists work]} {vlib work}
vmap work work

# Compile RTL files
vlog -sv rx_parity_checker.v
vlog -sv rx.v
vlog -sv tx.sv
vlog -sv transceiver.sv

# Compile testbench
vlog -sv tb_transceiver.sv

# Load simulation
vsim -voptargs=+acc work.tb_transceiver

# Clock and reset
add wave -divider "Clock and reset"
add wave sim:/tb_transceiver/clk
add wave sim:/tb_transceiver/rst_n

# Transmitter inputs
add wave -divider "TX inputs"
add wave sim:/tb_transceiver/tx_start
add wave -radix hex sim:/tb_transceiver/tx_data

# Transmitter
add wave -divider "Transmitter"
add wave sim:/tb_transceiver/DUT/tx_inst/current_state
add wave sim:/tb_transceiver/DUT/tx_busy
add wave -radix hex sim:/tb_transceiver/DUT/link_data

# Receiver
add wave -divider "Receiver"
add wave sim:/tb_transceiver/DUT/rx_inst/state
add wave -radix hex sim:/tb_transceiver/DUT/rx_data
add wave sim:/tb_transceiver/DUT/rx_valid
add wave sim:/tb_transceiver/DUT/rx_error

# Run simulation
run -all

# Fit waveform
wave zoom full
