# 1) Setup Clock at 400Mhz this time
create_clock [get_ports wb_clk_i] -name clk -period 2.5 -waveform {0 1.25} 

# ------------------------------------------------------------------------------

# 2) Setup clock latency of 200ps (0.2ns)
set_clock_latency 0.2 [get_clocks clk]

# ------------------------------------------------------------------------------

# 3) Setup clock uncertainty at 20ps (0.02ns)
set_clock_uncertainty -setup 0.02 [get_clocks clk] 
set_clock_uncertainty -hold 0.02 [get_clocks clk] 

# ------------------------------------------------------------------------------

# 4) Setup clock transition at 1% of period (changed to correspond to the new clock)
set_clock_transition 0.025 [get_clocks clk] 

# ------------------------------------------------------------------------------

# Pre-define input/output collections 
set my_inputs  [remove_from_collection [all_inputs] [get_ports wb_clk_i]]
set my_outputs [all_outputs]

# ------------------------------------------------------------------------------

# 5-6) Output Delays - Setup (Max): 0.50 ns and Hold (Min): 0.25 ns
set_output_delay -clock clk -max 0.50 -network_latency_included $my_outputs
set_output_delay -clock clk -min 0.25 -network_latency_included $my_outputs

# ------------------------------------------------------------------------------

# 7-8) Output Loads (Capacitance) Setup (Max): 0.3 pF and Hold (Min): 0.04 pF
set_load -max 0.3  $my_outputs
set_load -min 0.04 $my_outputs

# ------------------------------------------------------------------------------

# 9-10) Input Delays - Setup (Max): 0.50 ns and Hold (Min): 0.25 ns
set_input_delay -clock clk -max 0.50 -network_latency_included $my_inputs
set_input_delay -clock clk -min 0.25 -network_latency_included $my_inputs

# ------------------------------------------------------------------------------

# 11) Input/Driving Cell setup being Setup (Max): BUFX2 and Hold (Min): BUFX8
set_driving_cell -lib_cell BUFX2 -max $my_inputs
set_driving_cell -lib_cell BUFX8 -min $my_inputs
