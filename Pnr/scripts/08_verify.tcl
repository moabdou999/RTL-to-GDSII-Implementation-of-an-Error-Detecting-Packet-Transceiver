# 08_verify.tcl - Stage 8: Physical verification and final reports.
# Run: icc2_shell -f scripts/08_verify.tcl | tee logs/08_verify.log
source [file join [file dirname [file normalize [info script]]] 00_common.tcl]
file mkdir $rpt $out

puts "==== STAGE 08 verify: ${blk} ===="

stage_load ${blk}_7_finished

check_routes   > "${rpt}/06_finish_drc.rpt"
safe finish_pg  { check_pg_connectivity > "${rpt}/06_finish_pg.rpt" }
safe finish_pg_drc { check_pg_drc > "${rpt}/06_finish_pg_drc.rpt" }
safe finish_lvs { check_lvs -max_errors 0 > "${rpt}/06_finish_lvs.rpt" }
check_legality -verbose > "${rpt}/06_finish_legality.rpt"

report_qor                    > "${rpt}/qor.rpt"
report_timing -delay_type max -max_paths 10 -significant_digits 4 > "${rpt}/setup.rpt"
report_timing -delay_type min -max_paths 10 -significant_digits 4 > "${rpt}/hold.rpt"
report_constraints -all_violators > "${rpt}/violations.rpt"
report_design                 > "${rpt}/design.rpt"
safe design_physical { report_design -physical > "${rpt}/design_physical.rpt" }
report_power                  > "${rpt}/power.rpt"
report_utilization            > "${rpt}/utilization.rpt"
safe finish_congestion { report_congestion > "${rpt}/congestion.rpt" }

stage_save ${blk}_7_signoff_final
