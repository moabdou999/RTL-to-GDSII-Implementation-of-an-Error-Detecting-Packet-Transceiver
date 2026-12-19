set design transceiver

set_app_var search_path "/home/ahesham/Desktop/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

read_db -technology_library [list NangateOpenCellLibrary_ss0p95vn40c.db]

set_svf output/${design}.svf


# Set the top reference Design

read_verilog -container r {./rtl/tx.v ./rtl/rx_parity_checker.v ./rtl/rx.v ./rtl/transceiver.v}
set_top r:/WORK/${design}


# Set the top implementation Design
#set_implementation_design i:/WORK/${design}

read_verilog -container i "./output/${design}.v"
set_top i:/WORK/${design}



#Don't verify
#scan in
#set_dont_verify_points -type port r:/WORK/*/SI
#set_dont_verify_points -type port i:/WORK/*/SI

#scan_out
#set_dont_verify_points -type port r:/WORK/*/SO
#set_dont_verify_points -type port i:/WORK/*/SO




#Match compare points (DFFs and output ports) and run formal proof

match

######################### Run Verification ########################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

########################### Reporting #############################

#report_passing_points > "passing_points.rpt"
#report_failing_points > "failing_points.rpt"
#report_aborted_points > "aborted_points.rpt"
#report_unverified_points > "unverified_points.rpt"

report_status > formality_verification_result.rpt

########################### Start GUI #############################

start_gui