vlib work
vlog tx.sv +cover
vlog tx_tb.sv +cover
vsim -c -voptargs=+acc work.tx_tb -cover
add wave -r /*
run -all

stop

vcd2wlf wave.vcd wave.wlf
vsim -view wave.wlf