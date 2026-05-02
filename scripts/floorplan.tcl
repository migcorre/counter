source ../vars/global.tcl
source ../vars/tech.tcl

read_lef $vars(tech,tlef)
read_lef $vars(tech,stdcell_lef)
read_liberty $vars(tech,libs)
read_verilog $vars(design,outputs_dir)/$vars(design,top_name).v
link_design $vars(design,top_name)
read_sdc ../inputs/sdc/func.sdc
initialize_floorplan -site unithd -utilization 10 -aspect_ratio 1.0 -core_space 0.0 
source ../inputs/sky130hd.tracks
place_pins -random -hor_layers met3 -ver_layers met2

tapcell -tapcell_master $vars(tech,tapcell) -distance $vars(tech,tapcell_distance)

####################################
# global connections
####################################
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPWR} -power
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPB}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VGND} -ground
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VNB}
global_connect
####################################
# voltage domains
####################################
set_voltage_domain -name {CORE} -power {VDD} -ground {VSS}
####################################
# standard cell grid
####################################
define_pdn_grid -name {grid} -voltage_domains {CORE}
add_pdn_stripe -grid {grid} -layer {met1} -width {0.48} -pitch {5.44} -offset {0} -followpins
add_pdn_stripe -grid {grid} -layer {met4} -width {1.600} -pitch {27.140} -offset {13.570}
add_pdn_stripe -grid {grid} -layer {met5} -width {1.600} -pitch {27.200} -offset {13.600}
add_pdn_connect -grid {grid} -layers {met1 met4}
add_pdn_connect -grid {grid} -layers {met4 met5}

pdngen

write_db $vars(design,outputs_dir)/floorplan.tcl
