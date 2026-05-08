library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_LUT_16_7 is
-- Testbenches have no ports!
end TB_LUT_16_7;

architecture Behavioral of TB_LUT_16_7 is

    -- Component perfectly matches your uploaded LUT
    component LUT_16_7
        Port ( Address : in STD_LOGIC_VECTOR (3 downto 0);
               Data : out STD_LOGIC_VECTOR (6 downto 0));
    end component;

    -- Signals to drive inputs and read outputs
    signal Address : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal Data : STD_LOGIC_VECTOR (6 downto 0);

begin

    -- Wiring the testbench to your Look-Up Table
    UUT: LUT_16_7 port map (
        Address => Address, 
        Data => Data
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: Number 0
        -- Expect: Data = "1000000" (Active low, so only the middle G segment is off)
        Address <= "0000"; 
        wait for 20 ns;
        
        -- Test 2: Number 1
        -- Expect: Data = "1111001"
        Address <= "0001"; 
        wait for 20 ns;
        
        -- Test 3: Number 5
        -- Expect: Data = "0010010"
        Address <= "0101"; 
        wait for 20 ns;
        
        -- Test 4: Letter 'A' (Number 10)
        -- Expect: Data = "0001000"
        Address <= "1010"; 
        wait for 20 ns;
        
        -- Test 5: Letter 'F' (Number 15)
        -- Expect: Data = "0001110"
        Address <= "1111"; 
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;