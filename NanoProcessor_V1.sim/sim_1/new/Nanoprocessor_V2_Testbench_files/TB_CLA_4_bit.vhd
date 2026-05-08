library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_CLA_4_bit is
-- Testbenches have no ports!
end TB_CLA_4_bit;

architecture Behavioral of TB_CLA_4_bit is

    -- Component perfectly matches your uploaded CLA_4_bit
    component CLA_4_bit
        Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
               B : in STD_LOGIC_VECTOR (3 downto 0);
               C_in : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (3 downto 0);
               C_out : out STD_LOGIC);
    end component;

    -- Signals to drive inputs and read outputs
    signal A, B : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal C_in : STD_LOGIC := '0';
    signal S : STD_LOGIC_VECTOR (3 downto 0);
    signal C_out : STD_LOGIC;

begin

    -- Wiring the testbench to your 4-bit Carry Look-Ahead Adder
    UUT: CLA_4_bit port map (
        A => A, 
        B => B, 
        C_in => C_in, 
        S => S, 
        C_out => C_out
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: Standard Addition (3 + 2 = 5)
        -- Expect: S = "0101", C_out = '0'
        A <= "0011"; 
        B <= "0010"; 
        C_in <= '0';
        wait for 20 ns;
        
        -- Test 2: Addition with Carry In (5 + 4 + 1 = 10)
        -- Expect: S = "1010", C_out = '0'
        A <= "0101"; 
        B <= "0100"; 
        C_in <= '1';
        wait for 20 ns;
        
        -- Test 3: Carry Out Generation (15 + 1 = 16)
        -- Expect: S = "0000" (Because 16 doesn't fit in 4 bits), C_out = '1'
        A <= "1111"; 
        B <= "0001"; 
        C_in <= '0';
        wait for 20 ns;
        
        -- Test 4: Program Counter Increment Simulation (PC = 7, + 1)
        -- Expect: S = "1000", C_out = '0'
        A <= "0111"; 
        B <= "0001"; 
        C_in <= '0';
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;