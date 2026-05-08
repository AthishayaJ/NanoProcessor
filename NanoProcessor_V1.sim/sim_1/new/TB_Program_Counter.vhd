library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Program_Counter is
-- Testbenches have no ports!
end TB_Program_Counter;

architecture Behavioral of TB_Program_Counter is

    -- Component perfectly matches your uploaded 3-bit PC
    component Program_Counter
        Port ( D : in STD_LOGIC_VECTOR (2 downto 0);
               Res : in STD_LOGIC;
               Clk : in STD_LOGIC;
               Q : out STD_LOGIC_VECTOR (2 downto 0));
    end component;

    -- Signals to drive inputs and read outputs
    signal D, Q : STD_LOGIC_VECTOR (2 downto 0) := "000";
    signal Res, Clk : STD_LOGIC := '0';
    
    -- 10ns clock period for 100MHz simulation
    constant clk_period : time := 10 ns;

begin

    -- Wiring the testbench to your 3-bit Program Counter
    UUT: Program_Counter port map (
        D => D, 
        Res => Res, 
        Clk => Clk, 
        Q => Q
    );

    -- Generate the continuous ticking clock
    clk_process: process begin
        Clk <= '0'; wait for clk_period/2;
        Clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process begin
        -- Give the system time to settle
        wait for 10 ns;
        
        -- Test 1: Hard Reset to ensure the bookmark starts at line 0
        -- Expect: Q = "000"
        Res <= '1'; 
        wait for 20 ns;
        Res <= '0'; 
        
        -- Test 2: Simulate normal PC incrementing (counting up)
        -- Expect: Q updates to match D on the rising edge of the clock
        D <= "001"; wait for clk_period;
        D <= "010"; wait for clk_period;
        D <= "011"; wait for clk_period;
        
        -- Test 3: Simulate a Jump instruction (e.g., jumping to line 6)
        -- Expect: Q suddenly skips to "110"
        D <= "110"; wait for clk_period;
        
        -- Test 4: Reset again while running
        -- Expect: Q instantly drops back to "000" regardless of what D is
        Res <= '1'; 
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;
