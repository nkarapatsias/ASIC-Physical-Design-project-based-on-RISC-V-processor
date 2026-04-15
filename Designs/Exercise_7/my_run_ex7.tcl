#Load up all the required files
set_db library /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing/fast_vdd1v2_basicCells.lib

set_db lef_library {/home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_tech.lef /home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_macro.lef /home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_multibitsDFF.lef}

read_hdl /home/n/nkarapat/Desktop/mine_asic/hdl/picorv32.v

read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch

elaborate picorv32_wb

#Conformal after elaborate
write_netlist -lec > elab.v
write_do_lec -top picorv32_wb -golden_design rtl -revised_design elab.v -log_file rtl_elab.lec.log > rtl_elab.do

	
#Prevent the tool to synthesize scan flip flops (SDFF) since we didnt set any scan chains 	
set_db / .use_scan_seqs_for_non_dft false

 
init_design

read_sdc /home/n/nkarapat/Desktop/mine_asic/ex7/constraints_ex7.sdc

#Dividing paths into groups and setting their weights to 1 
define_cost_group -name I2R -weight 1
define_cost_group -name R2O -weight 1
define_cost_group -name R2R -weight 1
define_cost_group -name I2O -weight 1


path_group -from [all_inputs] -to [all_registers] -group I2R -name I2R
path_group -from [all_registers] -to [all_outputs] -group R2O -name R2O
path_group -from [all_registers] -to [all_registers] -group R2R -name R2R
path_group -from [all_inputs] -to [all_outputs] -group I2O -name I2O


#Running generic synthesis
syn_generic
#Conformal after generic synthesis
write_netlist -lec > generic.v
write_do_lec -top picorv32_wb -golden_design elab.v -revised_design generic.v -log_file elab_generic.lec.log > elab_generic.do

#Running mapping synthesis 
syn_map
#Conformal after mapped synthesis
write_netlist -lec > map.v
write_do_lec -top picorv32_wb -golden_design generic.v -revised_design map.v -log_file generic_fvmap.lec.log > generic_fvmap.do

#Running optimization synthesis
syn_opt
#Conformal after optimization synthesis
write_netlist -lec > opt.v
write_do_lec -top picorv32_wb -golden_design map.v -revised_design opt.v -log_file map_opt.lec.log > map_opt.do

#Conformal for rtl-opt comparison 
write_do_lec -top picorv32_wb -golden_design rtl -revised_design opt.v -log_file rtl_opt.lec.log > rtl_opt.do


#Generate files for Innovus
write_design -innovus picorv32_wb

