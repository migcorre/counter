clock_tree_synthesis -root_buf $vars(tech,cts_buffers) -buf_list $vars(tech,cts_buffers)
repair_clock_nets
detailed_placement
set_propagated_clock [all_clocks]
global_route -congestion_iterations 100
estimate_parasitics -global_routing
detailed_placement
