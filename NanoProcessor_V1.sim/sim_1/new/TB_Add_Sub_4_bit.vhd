----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/08/2026 06:21:46 PM
-- Design Name: 
-- Module Name: TB_Add_Sub_4_bit - Behavioral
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

entity TB_Add_Sub_4_bit is
-- Testbenches have no ports!
end TB_Add_Sub_4_bit;

architecture Behavioral of TB_Add_Sub_4_bit is

    -- Component perfectly matches your uploaded file
    component Add_Sub_4_bit
        Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
               B : in STD_LOGIC_VECTOR (3 downto 0);
               Add_Sub_Sel : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (3 downto 0);
               Overflow : out STD_LOGIC;
               Zero : out STD_LOGIC);
    end component;

    -- Signals to drive inputs and read outputs
    signal A, B : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal Add_Sub_Sel : STD_LOGIC := '0';
    signal S : STD_LOGIC_VECTOR (3 downto 0);
    signal Overflow, Zero : STD_LOGIC;

begin

    -- Wiring the testbench to your Add_Sub_4_bit unit
    UUT: Add_Sub_4_bit port map (
        A => A, 
        B => B, 
        Add_Sub_Sel => Add_Sub_Sel, 
        S => S, 
        Overflow => Overflow, 
        Zero => Zero
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: Standard Addition (3 + 2 = 5)
        -- Expect: S = 0101, Zero = 0, Overflow = 0
        A <= "0011"; 
        B <= "0010"; 
        Add_Sub_Sel <= '0'; 
        wait for 20 ns;
        
        -- Test 2: Standard Subtraction (7 - 4 = 3)
        -- Expect: S = 0011, Zero = 0, Overflow = 0
        A <= "0111"; 
        B <= "0100"; 
        Add_Sub_Sel <= '1'; 
        wait for 20 ns;
        
        -- Test 3: The ZERO Flag Test (4 - 4 = 0)
        -- Expect: S = 0000, Zero = 1, Overflow = 0
        A <= "0100"; 
        B <= "0100"; 
        Add_Sub_Sel <= '1'; 
        wait for 20 ns;
        
        -- Test 4: The OVERFLOW Flag Test (Add 7 + 1 = 8)
        -- Expect: S = 1000, Zero = 0, Overflow = 1 (Since +8 breaks 4-bit signed limits!)
        A <= "0111"; 
        B <= "0001"; 
        Add_Sub_Sel <= '0'; 
        wait for 20 ns;
        
        -- Test 5: Negative Result Test (2 - 5 = -3)
        -- Expect: S = 1101 (which is -3 in 2's complement), Zero = 0, Overflow = 0
        A <= "0010"; 
        B <= "0101"; 
        Add_Sub_Sel <= '1'; 
        wait for 20 ns;

        -- Stop simulation
        wait;
    end process;
end Behavioral;