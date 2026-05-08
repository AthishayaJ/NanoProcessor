library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Instruction_Decoder is
-- Testbenches have no ports!
end TB_Instruction_Decoder;

architecture Behavioral of TB_Instruction_Decoder is

    -- Component exactly matches your uploaded SIMPLE setup
    component Instruction_Decoder
        Port ( Instruction : in STD_LOGIC_VECTOR (11 downto 0);
               Reg_Check_Jump : in STD_LOGIC_VECTOR (3 downto 0);
               Reg_En : out STD_LOGIC_VECTOR (2 downto 0);
               Load_Sel : out STD_LOGIC;
               Immediate_Val : out STD_LOGIC_VECTOR (3 downto 0);
               Reg_Sel_A : out STD_LOGIC_VECTOR (2 downto 0);
               Reg_Sel_B : out STD_LOGIC_VECTOR (2 downto 0);
               Add_Sub_Sel : out STD_LOGIC;
               Jump_Flag : out STD_LOGIC;
               Jump_Address : out STD_LOGIC_VECTOR (2 downto 0));
    end component;

    -- Signals to drive the inputs and read the outputs
    signal Instruction : STD_LOGIC_VECTOR (11 downto 0) := (others => '0');
    signal Reg_Check_Jump : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal Reg_En, Reg_Sel_A, Reg_Sel_B : STD_LOGIC_VECTOR (2 downto 0);
    signal Load_Sel, Add_Sub_Sel, Jump_Flag : STD_LOGIC;
    signal Immediate_Val : STD_LOGIC_VECTOR (3 downto 0);
    signal Jump_Address : STD_LOGIC_VECTOR (2 downto 0);

begin

    -- Wiring the testbench signals to your simple decoder
    UUT: Instruction_Decoder port map (
        Instruction => Instruction, Reg_Check_Jump => Reg_Check_Jump,
        Reg_En => Reg_En, Load_Sel => Load_Sel, Immediate_Val => Immediate_Val,
        Reg_Sel_A => Reg_Sel_A, Reg_Sel_B => Reg_Sel_B, Add_Sub_Sel => Add_Sub_Sel,
        Jump_Flag => Jump_Flag, Jump_Address => Jump_Address
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: MOVI R1, 4 ("10 001 000 0100")
        -- Expect: Reg_En = 1, Load_Sel = 0, Immed = 4
        Instruction <= "100010000100"; 
        wait for 20 ns;
        
        -- Test 2: ADD R7, R1 ("00 111 001 0000")
        -- Expect: Reg_En = 7, Load_Sel = 1, Sel_A = 7, Sel_B = 1, Add_Sub_Sel = 0
        Instruction <= "001110010000"; 
        wait for 20 ns;
        
        -- Test 3: NEG R7 ("01 111 000 0000")
        -- Expect: Reg_En = 7, Load_Sel = 1, Sel_A = 0, Sel_B = 7, Add_Sub_Sel = 1
        Instruction <= "011110000000"; 
        wait for 20 ns;
        
        -- Test 4: JZR R7, 5 ("11 111 000 101") assuming R7 is 0
        -- Expect: Jump_Flag = 1, Jump_Address = 5
        Reg_Check_Jump <= "0000"; -- Simulating that the register holds zero
        Instruction <= "111110000101"; 
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;