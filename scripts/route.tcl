pin_access -bottom_routing_layer met1 -top_routing_layer met5

detailed_route -output_drc [make_result_file "../reports/route_drc.rpt"] \
               -output_maze [make_result_file "../reports/maze.log"] \
               -no_pin_access \
               -save_guide_updates \
               -bottom_routing_layer met1 \
               -top_routing_layer met5 \
               -verbose 0

filler_placement $vars(tech,fillers)
check_placement -verbose
  define_process_corner -ext_model_index 0 x
  extract_parasitics -ext_model_file  $vars(tech,rcx_rules)

  set spef_file [make_result_file ../outputs/max.spef]
  write_spef $spef_file



