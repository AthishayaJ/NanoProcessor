library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Nanoprocessor is
-- Testbenches have no ports!
end TB_Nanoprocessor;

architecture Behavioral of TB_Nanoprocessor is

    -- Component exactly matches your uploaded ADVANCED Nanoprocessor
    component Nanoprocessor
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
    end component;

    -- Signals to connect to the processor
    signal Clk : STD_LOGIC := '0';
    signal Reset : STD_LOGIC := '0';
    signal Zero, Overflow, Equal_Flag, LessThan_Flag, GreaterThan_Flag : STD_LOGIC;
    signal Reg_7_Out : STD_LOGIC_VECTOR (3 downto 0);
    signal S_Seg_Out : STD_LOGIC_VECTOR (6 downto 0);
    signal Anode : STD_LOGIC_VECTOR (3 downto 0);

    -- Simulate a 100 MHz clock (10 ns period)
    constant clk_period : time := 10 ns;

begin

    -- Wire the testbench signals to the advanced virtual processor
    UUT: Nanoprocessor port map (
        Clk => Clk,
        Reset => Reset,
        Zero => Zero,
        Overflow => Overflow,
        Equal_Flag => Equal_Flag,
        LessThan_Flag => LessThan_Flag,
        GreaterThan_Flag => GreaterThan_Flag,
        Reg_7_Out => Reg_7_Out,
        S_Seg_Out => S_Seg_Out,
        Anode => Anode
    );

    -- Generate the continuous ticking clock
    clk_process: process begin
        Clk <= '0';
        wait for clk_period/2;
        Clk <= '1';
        wait for clk_period/2;
    end process;

    -- The actual test steps
    stim_proc: process begin
        -- Step 1: Hold the Reset button down for 20 nanoseconds to clear all memory
        Reset <= '1';
        wait for 20 ns;
        
        -- Step 2: Release the Reset button and let the 16-line program run!
        Reset <= '0';
        
        -- Step 3: Wait long enough for your advanced ROM program to finish
        -- (Since you shrunk your Slow_Clk counter to 2, this will finish very quickly)
        wait for 800 ns;
        
        -- Stop the simulation
        wait;
    end process;

end Behavioral;