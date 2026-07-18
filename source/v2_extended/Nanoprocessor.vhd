library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Nanoprocessor is
    Port ( Clk : in STD_LOGIC;
           Reset : in STD_LOGIC;
           Zero : out STD_LOGIC;
           Overflow : out STD_LOGIC;
           Equal_Flag : out STD_LOGIC;
           LessThan_Flag : out STD_LOGIC;
           GreaterThan_Flag : out STD_LOGIC;
           Reg_7_Out : out STD_LOGIC_VECTOR (3 downto 0);
           S_Seg_Out : out STD_LOGIC_VECTOR (6 downto 0);
           Anode : out STD_LOGIC_VECTOR(3 downto 0));
end Nanoprocessor;

architecture Structural of Nanoprocessor is

    component Slow_Clk port (Clk_in : in STD_LOGIC; Clk_out : out STD_LOGIC); end component;
    component Program_Counter port (D : in STD_LOGIC_VECTOR(3 downto 0); Res, Clk : in STD_LOGIC; Q : out STD_LOGIC_VECTOR(3 downto 0)); end component;
    component Program_ROM port (Mem_Sel : in STD_LOGIC_VECTOR(3 downto 0); Instruction : out STD_LOGIC_VECTOR(11 downto 0)); end component;
    component Instruction_Decoder port (Instruction : in STD_LOGIC_VECTOR(11 downto 0); Reg_Check_Jump : in STD_LOGIC_VECTOR(3 downto 0); Reg_En : out STD_LOGIC_VECTOR(2 downto 0); Load_Sel : out STD_LOGIC; Immediate_Val : out STD_LOGIC_VECTOR(3 downto 0); Reg_Sel_A, Reg_Sel_B : out STD_LOGIC_VECTOR(2 downto 0); ALU_Sel : out STD_LOGIC_VECTOR(3 downto 0); Jump_Flag : out STD_LOGIC; Jump_Address : out STD_LOGIC_VECTOR(3 downto 0)); end component;
    component Register_Bank port (Clk, Res : in STD_LOGIC; Reg_En : in STD_LOGIC_VECTOR(2 downto 0); D : in STD_LOGIC_VECTOR(3 downto 0); R0, R1, R2, R3, R4, R5, R6, R7 : out STD_LOGIC_VECTOR(3 downto 0)); end component;
    component Mux_8_to_1_4_bit port (D0, D1, D2, D3, D4, D5, D6, D7 : in STD_LOGIC_VECTOR(3 downto 0); Sel : in STD_LOGIC_VECTOR(2 downto 0); Y : out STD_LOGIC_VECTOR(3 downto 0)); end component;
    component Mux_2_to_1_4_bit port (D0, D1 : in STD_LOGIC_VECTOR(3 downto 0); Sel : in STD_LOGIC; Y : out STD_LOGIC_VECTOR(3 downto 0)); end component;
    component CLA_4_bit port (A, B : in STD_LOGIC_VECTOR(3 downto 0); C_in : in STD_LOGIC; S : out STD_LOGIC_VECTOR(3 downto 0); C_out : out STD_LOGIC); end component;
    component ALU_4_bit port (A, B : in STD_LOGIC_VECTOR(3 downto 0); ALU_Sel : in STD_LOGIC_VECTOR(3 downto 0); S : out STD_LOGIC_VECTOR(3 downto 0); Overflow, Zero, Equal_Flag, LessThan_Flag, GreaterThan_Flag : out STD_LOGIC); end component;
    component LUT_16_7 port (Address : in STD_LOGIC_VECTOR(3 downto 0); Data : out STD_LOGIC_VECTOR(6 downto 0)); end component;

    signal Clk_Slow_Sig, Load_Sel_Sig, Jump_Flag_Sig : STD_LOGIC;
    signal PC_Out, Next_PC, PC_Plus_1, Jump_Addr_Sig : STD_LOGIC_VECTOR(3 downto 0);
    signal Inst_Bus : STD_LOGIC_VECTOR(11 downto 0);
    signal R_En_Sig, R_Sel_A_Sig, R_Sel_B_Sig : STD_LOGIC_VECTOR(2 downto 0);
    signal ALU_Sel_Sig : STD_LOGIC_VECTOR(3 downto 0); 
    signal Immed_Val_Sig, Data_Bus, ALU_Out, Mux_A_Out, Mux_B_Out : STD_LOGIC_VECTOR(3 downto 0);
    signal R0_S, R1_S, R2_S, R3_S, R4_S, R5_S, R6_S, R7_S : STD_LOGIC_VECTOR(3 downto 0);

begin
    Clk_Div: Slow_Clk port map (Clk_in => Clk, Clk_out => Clk_Slow_Sig);
    PC: Program_Counter port map (D => Next_PC, Res => Reset, Clk => Clk_Slow_Sig, Q => PC_Out);
    
    -- Add 1 to PC using the 4-bit CLA
    PC_Adder: CLA_4_bit port map (A => PC_Out, B => "0001", C_in => '0', S => PC_Plus_1, C_out => open);
    
    -- 4-bit Jump Mux
    Mux_Jump: Mux_2_to_1_4_bit port map (D0 => PC_Plus_1, D1 => Jump_Addr_Sig, Sel => Jump_Flag_Sig, Y => Next_PC);
    
    ROM: Program_ROM port map (Mem_Sel => PC_Out, Instruction => Inst_Bus);

    ID: Instruction_Decoder port map (
        Instruction => Inst_Bus, Reg_Check_Jump => Mux_A_Out, Reg_En => R_En_Sig, 
        Load_Sel => Load_Sel_Sig, Immediate_Val => Immed_Val_Sig, Reg_Sel_A => R_Sel_A_Sig, 
        Reg_Sel_B => R_Sel_B_Sig, ALU_Sel => ALU_Sel_Sig, Jump_Flag => Jump_Flag_Sig, Jump_Address => Jump_Addr_Sig
    );

    Mux_Load: Mux_2_to_1_4_bit port map (D0 => Immed_Val_Sig, D1 => ALU_Out, Sel => Load_Sel_Sig, Y => Data_Bus);

    RegBank: Register_Bank port map (
        Clk => Clk_Slow_Sig, Res => Reset, Reg_En => R_En_Sig, D => Data_Bus,
        R0 => R0_S, R1 => R1_S, R2 => R2_S, R3 => R3_S, R4 => R4_S, R5 => R5_S, R6 => R6_S, R7 => R7_S
    );

    Mux_A: Mux_8_to_1_4_bit port map (D0=>R0_S, D1=>R1_S, D2=>R2_S, D3=>R3_S, D4=>R4_S, D5=>R5_S, D6=>R6_S, D7=>R7_S, Sel=>R_Sel_A_Sig, Y=>Mux_A_Out);
    Mux_B: Mux_8_to_1_4_bit port map (D0=>R0_S, D1=>R1_S, D2=>R2_S, D3=>R3_S, D4=>R4_S, D5=>R5_S, D6=>R6_S, D7=>R7_S, Sel=>R_Sel_B_Sig, Y=>Mux_B_Out);

    ALU: ALU_4_bit port map (
        A => Mux_A_Out, B => Mux_B_Out, ALU_Sel => ALU_Sel_Sig, 
        S => ALU_Out, Overflow => Overflow, Zero => Zero,
        Equal_Flag => Equal_Flag, LessThan_Flag => LessThan_Flag, GreaterThan_Flag => GreaterThan_Flag
    );

    Reg_7_Out <= R7_S;
    Display: LUT_16_7 port map (Address => R7_S, Data => S_Seg_Out);
    Anode <= "1110";

end Structural;
