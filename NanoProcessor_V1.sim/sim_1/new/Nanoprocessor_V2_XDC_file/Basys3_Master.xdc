## Clock signal
set_property PACKAGE_PIN W5 [get_ports Clk]							
	set_property IOSTANDARD LVCMOS33 [get_ports Clk]

## Switches/Buttons (Center Push Button)
set_property PACKAGE_PIN U18 [get_ports Reset]						
	set_property IOSTANDARD LVCMOS33 [get_ports Reset]

## LEDs (For Register 7 Output - LD0 to LD3)
set_property PACKAGE_PIN U16 [get_ports {Reg_7_Out[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[0]}]
set_property PACKAGE_PIN E19 [get_ports {Reg_7_Out[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[1]}]
set_property PACKAGE_PIN U19 [get_ports {Reg_7_Out[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[2]}]
set_property PACKAGE_PIN V19 [get_ports {Reg_7_Out[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[3]}]

## Main ALU Flags (Zero = LD14, Overflow = LD15)
set_property PACKAGE_PIN P1 [get_ports Zero]					
	set_property IOSTANDARD LVCMOS33 [get_ports Zero]
set_property PACKAGE_PIN L1 [get_ports Overflow]					
	set_property IOSTANDARD LVCMOS33 [get_ports Overflow]

## Comparator Flags (Equal=LD11, Less=LD12, Greater=LD13)
set_property PACKAGE_PIN U3 [get_ports Equal_Flag]					
	set_property IOSTANDARD LVCMOS33 [get_ports Equal_Flag]
set_property PACKAGE_PIN P3 [get_ports LessThan_Flag]					
	set_property IOSTANDARD LVCMOS33 [get_ports LessThan_Flag]
set_property PACKAGE_PIN N3 [get_ports GreaterThan_Flag]					
	set_property IOSTANDARD LVCMOS33 [get_ports GreaterThan_Flag]

## 7-Segment Display Segments (A-G)
set_property PACKAGE_PIN W7 [get_ports {S_Seg_Out[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[0]}]
set_property PACKAGE_PIN W6 [get_ports {S_Seg_Out[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[1]}]
set_property PACKAGE_PIN U8 [get_ports {S_Seg_Out[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[2]}]
set_property PACKAGE_PIN V8 [get_ports {S_Seg_Out[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[3]}]
set_property PACKAGE_PIN U5 [get_ports {S_Seg_Out[4]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[4]}]
set_property PACKAGE_PIN V5 [get_ports {S_Seg_Out[5]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[5]}]
set_property PACKAGE_PIN U7 [get_ports {S_Seg_Out[6]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[6]}]

## 7-Segment Display Anodes (Activates only the right-most digit)
set_property PACKAGE_PIN U2 [get_ports {Anode[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Anode[0]}]
set_property PACKAGE_PIN U4 [get_ports {Anode[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Anode[1]}]
set_property PACKAGE_PIN V4 [get_ports {Anode[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Anode[2]}]
set_property PACKAGE_PIN W4 [get_ports {Anode[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Anode[3]}]