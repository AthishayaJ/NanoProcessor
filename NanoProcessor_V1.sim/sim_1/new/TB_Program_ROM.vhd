library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Program_ROM is
-- Testbenches have no ports!
end TB_Program_ROM;

architecture Behavioral of TB_Program_ROM is

    -- Component perfectly matches your uploaded 8-line ROM
    component Program_ROM
        Port ( Mem_Sel : in STD_LOGIC_VECTOR (2 downto 0);
               Instruction : out STD_LOGIC_VECTOR (11 downto 0));
    end component;

    -- Signals to drive inputs and read outputs
    signal Mem_Sel : STD_LOGIC_VECTOR (2 downto 0) := "000";
    signal Instruction : STD_LOGIC_VECTOR (11 downto 0);

begin

    -- Wiring the testbench to your Program ROM
    UUT: Program_ROM port map (
        Mem_Sel => Mem_Sel, 
        Instruction => Instruction
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: Read Line 0
        -- Expect: Instruction = "101110000001" (MOVI R7, 1)
        Mem_Sel <= "000"; 
        wait for 20 ns;
        
        -- Test 2: Read Line 1
        -- Expect: Instruction = "100010000010" (MOVI R1, 2)
        Mem_Sel <= "001"; 
        wait for 20 ns;
        
        -- Test 3: Read Line 2
        -- Expect: Instruction = "001110010000" (ADD R7, R1)
        Mem_Sel <= "010"; 
        wait for 20 ns;
        
        -- Test 4: Read Line 5 (The Halt Loop)
        -- Expect: Instruction = "110000000101" (JZR R0, 5)
        Mem_Sel <= "101"; 
        wait for 20 ns;
        
        -- Test 5: Read Line 7 (Empty Memory)
        -- Expect: Instruction = "000000000000"
        Mem_Sel <= "111"; 
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;