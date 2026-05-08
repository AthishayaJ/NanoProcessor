----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/08/2026 06:28:27 PM
-- Design Name: 
-- Module Name: TB_Adder_3_bit - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Adder_3_bit is
-- Testbenches have no ports!
end TB_Adder_3_bit;

architecture Behavioral of TB_Adder_3_bit is

    -- Component perfectly matches your uploaded file
    component Adder_3_bit
        Port ( A : in STD_LOGIC_VECTOR (2 downto 0);
               B : in STD_LOGIC_VECTOR (2 downto 0);
               S : out STD_LOGIC_VECTOR (2 downto 0));
    end component;

    -- Signals to drive inputs and read outputs
    signal A, B : STD_LOGIC_VECTOR (2 downto 0) := "000";
    signal S : STD_LOGIC_VECTOR (2 downto 0);

begin

    -- Wiring the testbench to your 3-bit adder
    UUT: Adder_3_bit port map (
        A => A, 
        B => B, 
        S => S
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: Standard Addition (0 + 1 = 1)
        -- Expect: S = "001"
        A <= "000"; 
        B <= "001"; 
        wait for 20 ns;
        
        -- Test 2: Standard Addition (3 + 2 = 5)
        -- Expect: S = "101"
        A <= "011"; 
        B <= "010"; 
        wait for 20 ns;
        
        -- Test 3: Standard Addition (4 + 3 = 7)
        -- Expect: S = "111"
        A <= "100"; 
        B <= "011"; 
        wait for 20 ns;
        
        -- Test 4: Roll-over test (7 + 1)
        -- Expect: S = "000" (Because it only holds 3 bits, it rolls back to 0)
        A <= "111"; 
        B <= "001"; 
        wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
end Behavioral;