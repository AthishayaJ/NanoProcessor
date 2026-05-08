library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Mux_2_to_1_4_bit is
-- Testbenches have no ports!
end TB_Mux_2_to_1_4_bit;

architecture Behavioral of TB_Mux_2_to_1_4_bit is

    -- Component perfectly matches your uploaded Mux
    component Mux_2_to_1_4_bit
        Port ( D0, D1 : in STD_LOGIC_VECTOR (3 downto 0); 
               Sel : in STD_LOGIC; 
               Y : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    -- Signals to drive inputs and read outputs
    signal D0, D1 : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal Sel : STD_LOGIC := '0';
    signal Y : STD_LOGIC_VECTOR (3 downto 0);

begin

    -- Wiring the testbench to your 4-bit Mux
    UUT: Mux_2_to_1_4_bit port map (
        D0 => D0, 
        D1 => D1, 
        Sel => Sel, 
        Y => Y
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Setup: Let's pretend D0 is a regular PC increment (e.g., Line 5)
        -- and D1 is a Jump Address (e.g., Line 12)
        D0 <= "0101"; -- 5
        D1 <= "1100"; -- 12
        wait for 20 ns;
        
        -- Test 1: Selector is 0 (No Jump)
        -- Expect: Y = "0101" (D0 passes through)
        Sel <= '0';
        wait for 20 ns;
        
        -- Test 2: Selector is 1 (Jump!)
        -- Expect: Y = "1100" (D1 passes through)
        Sel <= '1';
        wait for 20 ns;
        
        -- Test 3: Change D1 dynamically while Sel is still 1
        -- Expect: Y instantly changes to match the new D1
        D1 <= "1111"; -- 15
        wait for 20 ns;
        
        -- Test 4: Switch back to D0
        -- Expect: Y instantly drops back to "0101"
        Sel <= '0';
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;