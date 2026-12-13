if {![file exists work]} {vlib work}
vmap work work
vlog -sv ../../rtl/tx.sv
vlog -sv tb_tx.sv
vsim -voptargs=+acc work.tb_tx
add wave -divider "Clock and reset"
add wave sim:/tb_tx/DUT/clk sim:/tb_tx/DUT/rst_n
add wave -divider "TX input"
add wave sim:/tb_tx/DUT/tx_start
add wave -radix hex sim:/tb_tx/DUT/tx_data
add wave -divider "FSM and outputs"
add wave sim:/tb_tx/DUT/current_state
add wave sim:/tb_tx/DUT/tx_busy
add wave -radix hex sim:/tb_tx/DUT/tx_link_out
run -all
wave zoom full
