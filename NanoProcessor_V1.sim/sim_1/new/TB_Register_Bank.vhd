----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/08/2026 05:09:05 PM
-- Design Name: 
-- Module Name: TB_Register_Bank - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;


entity TB_Register_Bank is
-- Testbenches have no ports!
end TB_Register_Bank;

architecture Behavioral of TB_Register_Bank is
    component Register_Bank
        Port ( Clk : in STD_LOGIC;
               Res : in STD_LOGIC;
               Reg_En : in STD_LOGIC_VECTOR (2 downto 0);
               D : in STD_LOGIC_VECTOR (3 downto 0);
               R0, R1, R2, R3, R4, R5, R6, R7 : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    signal Clk, Res : STD_LOGIC := '0';
    signal Reg_En : STD_LOGIC_VECTOR (2 downto 0) := "000";
    signal D : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal R0, R1, R2, R3, R4, R5, R6, R7 : STD_LOGIC_VECTOR (3 downto 0);
    constant clk_period : time := 10 ns;
begin
    UUT: Register_Bank port map (
        Clk => Clk, Res => Res, Reg_En => Reg_En, D => D,
        R0 => R0, R1 => R1, R2 => R2, R3 => R3, R4 => R4, R5 => R5, R6 => R6, R7 => R7
    );

    clk_process: process begin
        Clk <= '0'; wait for clk_period/2;
        Clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process begin
        -- 1. Hard Reset
        Res <= '1'; wait for 20 ns;
        Res <= '0'; wait for 10 ns;
        
        -- 2. Try to write the number 5 ("0101") into Register 2
        D <= "0101"; Reg_En <= "010"; wait for clk_period;
        
        -- 3. Try to write the number 9 ("1001") into Register 7
        D <= "1001"; Reg_En <= "111"; wait for clk_period;
        
        -- 4. Try to write the number 4 into R0 (Should fail, R0 is always 0!)
        D <= "0100"; Reg_En <= "000"; wait for clk_period;
        
        -- 5. Hit the Reset button to ensure everything drops back to zero
        Res <= '1'; wait for 20 ns;
        
        wait;
    end process;
end Behavioral;
