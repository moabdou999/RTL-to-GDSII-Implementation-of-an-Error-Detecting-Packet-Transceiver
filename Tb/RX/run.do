if {![file exists work]} {vlib work}
vmap work work
# Change extensions here if your RTL uses .sv.
vlog rx_parity_checker.v rx.v
vlog -sv tb_rx.sv
vsim -voptargs=+acc work.tb_rx
add wave -divider "Clock and reset"
add wave sim:/tb_rx/DUT/clk sim:/tb_rx/DUT/rst_n
add wave -divider "RX input"
add wave -radix hex sim:/tb_rx/DUT/rx_link_in
add wave -divider "Parity checker"
add wave sim:/tb_rx/DUT/syndrome sim:/tb_rx/DUT/word_err
add wave -divider "FSM and outputs"
add wave sim:/tb_rx/DUT/state
add wave -radix hex sim:/tb_rx/DUT/rx_data
add wave sim:/tb_rx/DUT/rx_valid sim:/tb_rx/DUT/rx_error
run -all
wave zoom full
