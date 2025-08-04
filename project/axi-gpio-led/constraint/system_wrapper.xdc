
create_clock -period 10.000 -name sys_clk_clk_p [get_ports sys_clk_clk_p]

set_property PACKAGE_PIN E22 [get_ports sys_clk_clk_p]
set_property IOSTANDARD DIFF_SSTL12 [get_ports sys_clk_clk_p]

set_property PACKAGE_PIN AP13   [get_ports UART_rxd]
set_property IOSTANDARD LVCMOS33 [get_ports UART_rxd]

set_property PACKAGE_PIN AN13   [get_ports UART_txd]
set_property IOSTANDARD LVCMOS33 [get_ports UART_txd]

set_property PACKAGE_PIN AE25 [get_ports sys_rst_n]
set_property IOSTANDARD LVCMOS18 [get_ports sys_rst_n]

set_property PACKAGE_PIN AE11 [get_ports {LED_tri_io[6]}]
set_property PACKAGE_PIN AM10 [get_ports {LED_tri_io[5]}]
set_property PACKAGE_PIN AL10 [get_ports {LED_tri_io[4]}]
set_property PACKAGE_PIN AN8 [get_ports {LED_tri_io[3]}]
set_property PACKAGE_PIN AP8 [get_ports {LED_tri_io[2]}]
set_property PACKAGE_PIN AN9 [get_ports {LED_tri_io[1]}]
set_property PACKAGE_PIN AP9 [get_ports {LED_tri_io[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED_tri_io[*]}]

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property BITSTREAM.GENERAL.COMPRESS true [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 50 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE Yes [current_design]
