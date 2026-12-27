create_clock -name CLOCK_50 -period 20.000 [get_ports {CLOCK_50}]
derive_clock_uncertainty
# Asynchronous external controls are synchronized in RTL, except active-low reset.
set_false_path -from [get_ports {KEY[*] SW[*]}]
