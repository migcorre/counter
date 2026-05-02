yosys -import 
source ../vars/global.tcl

# read design
read_verilog $vars(design,rtl_dir)/counter.v

source ../vars/tech.tcl
# elaborate design hierarchy
hierarchy -check -top $vars(design,top_name)

synth -top $vars(design,top_name) 

dfflibmap -liberty $vars(tech,libs)
abc -liberty $vars(tech,libs)
clean

# write synthesized design
write_verilog $vars(design,outputs_dir)/$vars(design,top_name).v
