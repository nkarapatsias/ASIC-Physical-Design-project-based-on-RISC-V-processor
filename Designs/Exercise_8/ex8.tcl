#Load up all the required files
set_db library /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing/fast_vdd1v2_basicCells.lib

set_db lef_library {/mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_tech.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_macro.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_multibitsDFF.lef}

read_hdl /home/n/nkarapat/Desktop/mine_asic/hdl/picorv32.v

read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch

elaborate picorv32_wb

#Prevent the tool to synthesize scan flip flops (SDFF) since we didnt set any scan chains 	
set_db / .use_scan_seqs_for_non_dft false 

init_design

read_sdc /home/n/nkarapat/Desktop/mine_asic/To submit/Exercise_8/constraints_ex8.sdc

#Dividing paths into groups and setting their weights to 1 
define_cost_group -name I2R -weight 1
define_cost_group -name R2O -weight 1
define_cost_group -name R2R -weight 1
define_cost_group -name I2O -weight 1

path_group -from [all_inputs] -to [all_registers] -group I2R -name I2R
path_group -from [all_registers] -to [all_outputs] -group R2O -name R2O
path_group -from [all_registers] -to [all_registers] -group R2R -name R2R
path_group -from [all_inputs] -to [all_outputs] -group I2O -name I2O

#Running the synthesis
syn_generic 
syn_map
syn_opt

#Produce files for innovus
write_design -innovus picorv32_wb

