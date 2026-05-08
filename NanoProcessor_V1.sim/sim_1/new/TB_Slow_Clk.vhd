library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Slow_Clk is
-- Testbenches have no ports!
end TB_Slow_Clk;

architecture Behavioral of TB_Slow_Clk is

    -- Component perfectly matches your uploaded Slow Clock
    component Slow_Clk
        Port ( Clk_in : in STD_LOGIC;
               Clk_out : out STD_LOGIC);
    end component;

    -- Signals to drive inputs and read outputs
    signal Clk_in : STD_LOGIC := '0';
    signal Clk_out : STD_LOGIC;
    
    -- 10ns period perfectly mimics the 100MHz crystal on your Basys 3 board
    constant clk_period : time := 10 ns;

begin

    -- Wiring the testbench to your Slow Clock
    UUT: Slow_Clk port map (
        Clk_in => Clk_in,
        Clk_out => Clk_out
    );

    -- Generate the continuous high-speed 100MHz input clock
    clk_process: process begin
        Clk_in <= '0';
        wait for clk_period/2;
        Clk_in <= '1';
        wait for clk_period/2;
    end process;

    stim_proc: process begin
        -- Because the clock runs entirely on its own, we don't need to manually 
        -- toggle buttons. We just wait and watch the waves generate!
        
        -- Wait enough time to see multiple slow clock pulses
        wait for 100 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;