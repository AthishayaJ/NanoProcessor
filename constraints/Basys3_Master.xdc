## Clock signal
# Mapped to the board's internal 100MHz oscillator
set_property PACKAGE_PIN W5 [get_ports Clk]							
	set_property IOSTANDARD LVCMOS33 [get_ports Clk]

## Switches/Buttons
# Mapped to the Center Push Button
set_property PACKAGE_PIN U18 [get_ports Reset]						
	set_property IOSTANDARD LVCMOS33 [get_ports Reset]

## LEDs (For Register 7 Output)
# Reg_7_Out(0) mapped to LD0
set_property PACKAGE_PIN U16 [get_ports {Reg_7_Out[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[0]}]
# Reg_7_Out(1) mapped to LD1
set_property PACKAGE_PIN E19 [get_ports {Reg_7_Out[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[1]}]
# Reg_7_Out(2) mapped to LD2
set_property PACKAGE_PIN U19 [get_ports {Reg_7_Out[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[2]}]
# Reg_7_Out(3) mapped to LD3
set_property PACKAGE_PIN V19 [get_ports {Reg_7_Out[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {Reg_7_Out[3]}]

## LEDs (For Flags)
# Zero Flag mapped to LD14
set_property PACKAGE_PIN P1 [get_ports Zero]					
	set_property IOSTANDARD LVCMOS33 [get_ports Zero]
# Overflow Flag mapped to LD15
set_property PACKAGE_PIN L1 [get_ports Overflow]					
	set_property IOSTANDARD LVCMOS33 [get_ports Overflow]

## 7-Segment Display Segments
# S_Seg_Out(0) -> Segment A
set_property PACKAGE_PIN W7 [get_ports {S_Seg_Out[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[0]}]
# S_Seg_Out(1) -> Segment B
set_property PACKAGE_PIN W6 [get_ports {S_Seg_Out[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[1]}]
# S_Seg_Out(2) -> Segment C
set_property PACKAGE_PIN U8 [get_ports {S_Seg_Out[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[2]}]
# S_Seg_Out(3) -> Segment D
set_property PACKAGE_PIN V8 [get_ports {S_Seg_Out[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[3]}]
# S_Seg_Out(4) -> Segment E
set_property PACKAGE_PIN U5 [get_ports {S_Seg_Out[4]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[4]}]
# S_Seg_Out(5) -> Segment F
set_property PACKAGE_PIN V5 [get_ports {S_Seg_Out[5]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[5]}]
# S_Seg_Out(6) -> Segment G
set_property PACKAGE_PIN U7 [get_ports {S_Seg_Out[6]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {S_Seg_Out[6]}]
	
set_property PACKAGE_PIN U2 [get_ports {Anode[0]}]					
        set_property IOSTANDARD LVCMOS33 [get_ports {Anode[0]}]
    set_property PACKAGE_PIN U4 [get_ports {Anode[1]}]                    
        set_property IOSTANDARD LVCMOS33 [get_ports {Anode[1]}]
    set_property PACKAGE_PIN V4 [get_ports {Anode[2]}]                    
        set_property IOSTANDARD LVCMOS33 [get_ports {Anode[2]}]
    set_property PACKAGE_PIN W4 [get_ports {Anode[3]}]                    
        set_property IOSTANDARD LVCMOS33 [get_ports {Anode[3]}]