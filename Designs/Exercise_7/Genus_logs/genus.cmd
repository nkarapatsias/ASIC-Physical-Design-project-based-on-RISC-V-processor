# Cadence Genus(TM) Synthesis Solution, Version 21.15-s080_1, built Sep 23 2022 12:57:55

# Date: Thu Feb 26 20:46:25 2026
# Host: cn90.it.auth.gr (x86_64 w/Linux 5.14.0-570.52.1.el9_6.x86_64) (12cores*12cpus*1physical cpu*Intel(R) Xeon(R) Gold 6230 CPU @ 2.10GHz 28160KB)
# OS:   Rocky Linux release 9.7 (Blue Onyx)

set_db library /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing/fast_vdd1v2_basicCells.lib
set_db lef_library {/home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_tech.lef /home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_macro.lef /home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_multibitsDFF.lef}
read_hdl /home/n/nkarapat/Desktop/mine_asic/hdl/picorv32.v
read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch
elaborate picorv32_wb
write_netlist -lec > elab.v
write_do_lec -top picorv32_wb -golden_design rtl -revised_design elab.v -log_file rtl_elab.lec.log > rtl_elab.do
set_db / .use_scan_seqs_for_non_dft false
 
init_design
read_sdc /home/n/nkarapat/Desktop/mine_asic/ex7/constraints_ex7.sdc
define_cost_group -name I2R -weight 1
define_cost_group -name R2O -weight 1
define_cost_group -name R2R -weight 1
define_cost_group -name I2O -weight 1
path_group -from [all_inputs] -to [all_registers] -group I2R -name I2R
path_group -from [all_registers] -to [all_outputs] -group R2O -name R2O
path_group -from [all_registers] -to [all_registers] -group R2R -name R2R
path_group -from [all_inputs] -to [all_outputs] -group I2O -name I2O
syn_generic
write_netlist -lec > generic.v
write_do_lec -top picorv32_wb -golden_design elab.v -revised_design generic.v -log_file elab_generic.lec.log > elab_generic.do
syn_map
write_netlist -lec > map.v
write_do_lec -top picorv32_wb -golden_design generic.v -revised_design map.v -log_file generic_fvmap.lec.log > generic_fvmap.do
syn_opt
write_netlist -lec > opt.v
write_do_lec -top picorv32_wb -golden_design map.v -revised_design opt.v -log_file map_opt.lec.log > map_opt.do
write_do_lec -top picorv32_wb -golden_design rtl -revised_design opt.v -log_file rtl_opt.lec.log > rtl_opt.do
write_design -innovus picorv32_wb
