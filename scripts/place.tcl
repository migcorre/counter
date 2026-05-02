set global_routing_layers met1-met5               
set global_routing_clock_layers met3-met5         
                         
set_routing_layers -signal met1-met5 -clock met3-met5
 
global_placement -routability_driven -density 0.3  

source $vars(tech,rc)
set_wire_rc -signal -layer met2
set_wire_rc -clock  -layer met5

estimate_parasitics -placement

repair_design

repair_tie_fanout -separation $vars(tech,tie_distance) $vars(tech,tielo_port)
repair_tie_fanout -separation $vars(tech,tie_distance) $vars(tech,tiehi_port)

detailed_placement

