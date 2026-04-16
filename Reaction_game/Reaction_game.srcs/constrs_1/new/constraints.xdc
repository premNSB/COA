## ================= CLOCK =================
set_property PACKAGE_PIN E3 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.0 [get_ports clk]


## ================= SWITCHES =================
set_property PACKAGE_PIN J15 [get_ports sw[0]]
set_property PACKAGE_PIN L16 [get_ports sw[1]]
set_property PACKAGE_PIN M13 [get_ports sw[2]]
set_property PACKAGE_PIN R15 [get_ports sw[3]]
set_property PACKAGE_PIN R17 [get_ports sw[4]]
set_property PACKAGE_PIN T18 [get_ports sw[5]]
set_property PACKAGE_PIN U18 [get_ports sw[6]]
set_property PACKAGE_PIN R13 [get_ports sw[7]]

set_property IOSTANDARD LVCMOS33 [get_ports {sw[*]}]


## ================= LEDS =================
set_property PACKAGE_PIN H17 [get_ports led[0]]
set_property PACKAGE_PIN K15 [get_ports led[1]]
set_property PACKAGE_PIN J13 [get_ports led[2]]
set_property PACKAGE_PIN N14 [get_ports led[3]]
set_property PACKAGE_PIN R18 [get_ports led[4]]
set_property PACKAGE_PIN V17 [get_ports led[5]]
set_property PACKAGE_PIN U17 [get_ports led[6]]
set_property PACKAGE_PIN U16 [get_ports led[7]]

set_property IOSTANDARD LVCMOS33 [get_ports {led[*]}]


## ================= PUSH BUTTONS =================
set_property PACKAGE_PIN N17 [get_ports btnC]
set_property PACKAGE_PIN M18 [get_ports btnU]
set_property PACKAGE_PIN P17 [get_ports btnL]
set_property PACKAGE_PIN M17 [get_ports btnR]
set_property PACKAGE_PIN P18 [get_ports btnD]

set_property IOSTANDARD LVCMOS33 [get_ports {btnC btnU btnL btnR btnD}]


## ================= 7-SEGMENT DISPLAY =================
# Segments
set_property PACKAGE_PIN T10 [get_ports seg[0]]
set_property PACKAGE_PIN R10 [get_ports seg[1]]
set_property PACKAGE_PIN K16 [get_ports seg[2]]
set_property PACKAGE_PIN K13 [get_ports seg[3]]
set_property PACKAGE_PIN P15 [get_ports seg[4]]
set_property PACKAGE_PIN T11 [get_ports seg[5]]
set_property PACKAGE_PIN L18 [get_ports seg[6]]

# Decimal point
set_property PACKAGE_PIN H15 [get_ports dp]

# Anodes
set_property PACKAGE_PIN J17 [get_ports an[0]]
set_property PACKAGE_PIN J18 [get_ports an[1]]
set_property PACKAGE_PIN T9  [get_ports an[2]]
set_property PACKAGE_PIN J14 [get_ports an[3]]

set_property IOSTANDARD LVCMOS33 [get_ports {seg[*] dp an[*]}]


## ================= CONFIG (IMPORTANT) =================
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]