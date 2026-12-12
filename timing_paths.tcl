project_open N64 -revision N64
create_timing_netlist
read_sdc
update_timing_netlist
foreach cond {{7_slow_1100mv_85c} {7_slow_1100mv_0c}} {
  set_operating_conditions $cond
  update_timing_netlist
  foreach pat {*general[1]*divclk *general[0]*divclk *general[2]*divclk} {
    set clk [get_clocks $pat]
    puts "########## $cond  TO CLOCK $pat"
    report_timing -to_clock $clk -setup -npaths 150 -detail summary -stdout
  }
}
foreach pat {*general[1]*divclk *general[0]*divclk} {
  set_operating_conditions 7_slow_1100mv_85c
  update_timing_netlist
  puts "########## DETAIL worst 8 paths $pat"
  report_timing -to_clock [get_clocks $pat] -setup -npaths 8 -detail full_path -stdout
}
delete_timing_netlist
project_close
