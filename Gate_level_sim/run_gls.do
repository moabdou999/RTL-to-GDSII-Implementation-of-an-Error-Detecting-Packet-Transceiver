onerror {abort}
catch {quit -sim}

transcript file gls_vectors_transcript.log
transcript on

foreach f {NangateOpenCellLibrary.v transceiver.v transceiver.sdf tb_transceiver.sv test_vectors.txt expected.txt} {
    if {![file exists $f]} {
        error "Missing input file: $f"
    }
}

# ==========================================
# Prepare a local simulation library copy
# ==========================================

set fp [open NangateOpenCellLibrary.v r]
set lib_text [read $fp]
close $fp

# Locate only the DFFR_X1 module
set first [string first {module DFFR_X1 (} $lib_text]

if {$first < 0} {
    error "DFFR_X1 module not found"
}

set last [string first {endmodule} $lib_text $first]

if {$last < 0} {
    error "DFFR_X1 endmodule not found"
}

set last [expr {$last + 8}]

set dff_module [string range $lib_text $first $last]

# Enable TETRAMAX only for DFFR_X1
set modified_module "`define TETRAMAX\n${dff_module}\n`undef TETRAMAX\n"

set modified_lib [string replace $lib_text $first $last $modified_module]

set fp [open NangateOpenCellLibrary_gls.v w]
puts -nonewline $fp $modified_lib
close $fp

# ==========================================
# Create simulation library
# ==========================================

if {![file isdirectory gls_reset_work]} {
    vlib gls_reset_work
}

vmap gls_reset_work gls_reset_work

# ==========================================
# Compile
# ==========================================

vlog -work gls_reset_work -timescale 1ns/1ps NangateOpenCellLibrary_gls.v

vlog -work gls_reset_work -timescale 1ns/1ps transceiver.v

vlog -work gls_reset_work -sv -timescale 1ns/1ps tb_transceiver.sv

# ==========================================
# SDF annotation
# ==========================================

vsim -t 1ps -voptargs="+acc" -sdfmax /tb_transceiver/DUT=transceiver.sdf +sdf_verbose -sdfreport=sdf_vectors_report.txt -wlf gls_vectors_wave.wlf gls_reset_work.tb_transceiver

onfinish stop

# ==========================================
# Waveforms
# ==========================================

log -r sim:/tb_transceiver/*

add wave sim:/tb_transceiver/clk
add wave sim:/tb_transceiver/rst_n
add wave sim:/tb_transceiver/tx_start
add wave -radix hexadecimal sim:/tb_transceiver/tx_data
add wave sim:/tb_transceiver/tx_busy
add wave -radix hexadecimal sim:/tb_transceiver/DUT/link_data
add wave -radix hexadecimal sim:/tb_transceiver/rx_data
add wave sim:/tb_transceiver/rx_valid
add wave sim:/tb_transceiver/rx_error

# FSM states
add wave -radix binary sim:/tb_transceiver/gls_tx_state
add wave -radix binary sim:/tb_transceiver/DUT/rx_inst/state

# Reset debugging
add wave sim:/tb_transceiver/DUT/rx_inst/rx_data_reg_0_/RN
add wave sim:/tb_transceiver/DUT/rx_inst/rx_data_reg_0_/D
add wave sim:/tb_transceiver/DUT/rx_inst/rx_data_reg_0_/Q

# Verification counters
add wave -radix decimal sim:/tb_transceiver/cycle_count
add wave -radix decimal sim:/tb_transceiver/pass_count
add wave -radix decimal sim:/tb_transceiver/fail_count

run -all
wave zoom full