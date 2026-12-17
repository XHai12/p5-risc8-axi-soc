###############################################################################
# Created by write_sdc
###############################################################################
current_design risc8_soc_top
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 10.0000 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty 0.2500 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_cmp}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {cap_in}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rst_n}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {uart_rx}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[0]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[1]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[2]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[3]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[4]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[5]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[6]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_dac[7]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {adc_sample}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {bus_err}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[0]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[1]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[2]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[3]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[4]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[5]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[6]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {gpio_out[7]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {halted}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {pwm_out}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {timer_irq}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {uart_tx}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {adc_sample}]
set_load -pin_load 0.0334 [get_ports {bus_err}]
set_load -pin_load 0.0334 [get_ports {halted}]
set_load -pin_load 0.0334 [get_ports {pwm_out}]
set_load -pin_load 0.0334 [get_ports {timer_irq}]
set_load -pin_load 0.0334 [get_ports {uart_tx}]
set_load -pin_load 0.0334 [get_ports {adc_dac[7]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[6]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[5]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[4]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[3]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[2]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[1]}]
set_load -pin_load 0.0334 [get_ports {adc_dac[0]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[7]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[6]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[5]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[4]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[3]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[2]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[1]}]
set_load -pin_load 0.0334 [get_ports {gpio_out[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {adc_cmp}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {cap_in}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_n}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {uart_rx}]
###############################################################################
# Design Rules
###############################################################################
set_max_fanout 10.0000 [current_design]
