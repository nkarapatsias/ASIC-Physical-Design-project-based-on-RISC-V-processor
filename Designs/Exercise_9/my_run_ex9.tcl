#Load up all the required files
set_db library /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing/fast_vdd1v2_basicCells.lib

set_db lef_library {/home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_tech.lef /home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_macro.lef /home/n/nkarapat/Desktop/mine_asic/lef_files/gsclib045_multibitsDFF.lef}

read_hdl /home/n/nkarapat/Desktop/mine_asic/hdl/picorv32.v

read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch

set_db lp_insert_clock_gating true

elaborate picorv32_wb

set_db / .use_scan_seqs_for_non_dft false
set_db design_power_effort high 
set_db opt_leakage_to_dynamic_ratio 0.5

init_design

read_sdc /home/n/nkarapat/Desktop/mine_asic/ex9/constraints_ex9.sdc

#Dividing paths into groups and setting their weights to 1 
define_cost_group -name I2R -weight 1
define_cost_group -name R2O -weight 1
define_cost_group -name R2R -weight 1
define_cost_group -name I2O -weight 1

path_group -from [all_inputs] -to [all_registers] -group I2R -name I2R
path_group -from [all_registers] -to [all_outputs] -group R2O -name R2O
path_group -from [all_registers] -to [all_registers] -group R2R -name R2R
path_group -from [all_inputs] -to [all_outputs] -group I2O -name I2O


# Setup DFT
# NOTE: Moved port creation BEFORE database attribute assignment

define_test_clock -name scanclk -period 20000 [get_ports wb_clk_i]
define_shift_enable -name se -active high -create_port se 
define_test_mode -name test_mode -active high -create_port test_mode 

set_db / .dft_scan_style muxed_scan 
set_db / .dft_prefix DFT_ 
set_db / .dft_identify_top_level_test_clocks true 
set_db / .dft_identify_test_signals true 
set_db / .dft_identify_internal_test_clocks true 

set_db "design:picorv32_wb" .dft_scan_map_mode tdrc_pass 
set_db "design:picorv32_wb" .dft_connect_shift_enable_during_mapping tie_off 
set_db "design:picorv32_wb" .dft_connect_scan_data_pins_during_mapping loopback

set_db "design:picorv32_wb" .dft_scan_output_preference auto 
set_db "design:picorv32_wb" .dft_lockup_element_type preferred_level_sensitive
set_db "design:picorv32_wb" .dft_mix_clock_edges_in_scan_chains true 
set_db "design:picorv32_wb" .lp_clock_gating_test_signal test_mode


#Running the synthesis
syn_generic 
syn_map

#Verify DFT scan chains
check_dft_rules
report_scan_registers
report_scan_setup 
convert_to_scan
define_scan_chain -name top_chain -sdi scan_in -sdo scan_out -shift_enable se -create_ports
connect_scan_chains -auto_create_chains 

report_scan_chains
report_scan_setup
write_scandef > picorv32_wb.scandef
write_dft_abstract_model
write_hdl -abstract
write_script -analyze_all_scan_chains

#Running syn_opt after setting up the DFT to fix any delays caused by scan chains
syn_opt

#Generate files for Innovus
write_design -innovus picorv32_wb
