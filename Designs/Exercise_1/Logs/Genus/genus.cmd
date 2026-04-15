# Cadence Genus(TM) Synthesis Solution, Version 21.15-s080_1, built Sep 23 2022 12:57:55

# Date: Wed Feb 25 15:32:44 2026
# Host: cn93.it.auth.gr (x86_64 w/Linux 5.14.0-570.52.1.el9_6.x86_64) (12cores*12cpus*1physical cpu*Intel(R) Xeon(R) Gold 6230 CPU @ 2.10GHz 28160KB)
# OS:   Rocky Linux release 9.7 (Blue Onyx)

set_db library /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing/fast_vdd1v2_basicCells.lib
set_db lef_library {/mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_tech.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_macro.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_multibitsDFF.lef}
read_hdl /home/n/nkarapat/Desktop/mine_asic/hdl/picorv32.v
read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch
elaborate picorv32_wb
set_db / .use_scan_seqs_for_non_dft false
init_design
read_sdc /home/n/nkarapat/Desktop/mine_asic/Project_scripts/constraints.sdc
define_cost_group -name I2R -weight 1
define_cost_group -name R2O -weight 1
define_cost_group -name R2R -weight 1
define_cost_group -name I2O -weight 1
path_group -from [all_inputs] -to [all_registers] -group I2R -name I2R
path_group -from [all_registers] -to [all_outputs] -group R2O -name R2O
path_group -from [all_registers] -to [all_registers] -group R2R -name R2R
path_group -from [all_inputs] -to [all_outputs] -group I2O -name I2O
syn_generic
syn_map
syn_opt
write_design -innovus picorv32
write_design -innovus picorv32_wb
report_gates
report_qor
report_power
report_area
