----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 08:54:05 AM
-- Design Name: 
-- Module Name: Register_Bank - Behavioral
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

entity Register_Bank is
    Port ( Clk : in STD_LOGIC;
           Res : in STD_LOGIC;
           Reg_En : in STD_LOGIC_VECTOR (2 downto 0);
           D : in STD_LOGIC_VECTOR (3 downto 0);
           R0, R1, R2, R3, R4, R5, R6, R7 : out STD_LOGIC_VECTOR (3 downto 0));
end Register_Bank;

architecture Structural of Register_Bank is
    component Decoder_3_to_8
        Port ( I : in STD_LOGIC_VECTOR (2 downto 0); En : in STD_LOGIC; Y : out STD_LOGIC_VECTOR (7 downto 0));
    end component;
    
    component Reg_4_bit
        Port ( D : in STD_LOGIC_VECTOR (3 downto 0); En, Clk, Res : in STD_LOGIC; Q : out STD_LOGIC_VECTOR (3 downto 0));
    end component;
    
    signal Y : STD_LOGIC_VECTOR (7 downto 0);
begin
    -- The decoder is always enabled ('1') to route the Reg_En signal
    Dec: Decoder_3_to_8 port map (I => Reg_En, En => '1', Y => Y);

    R0 <= "0000"; -- Hardcoded Read-Only
    
    Reg1: Reg_4_bit port map (D => D, En => Y(1), Clk => Clk, Res => Res, Q => R1);
    Reg2: Reg_4_bit port map (D => D, En => Y(2), Clk => Clk, Res => Res, Q => R2);
    Reg3: Reg_4_bit port map (D => D, En => Y(3), Clk => Clk, Res => Res, Q => R3);
    Reg4: Reg_4_bit port map (D => D, En => Y(4), Clk => Clk, Res => Res, Q => R4);
    Reg5: Reg_4_bit port map (D => D, En => Y(5), Clk => Clk, Res => Res, Q => R5);
    Reg6: Reg_4_bit port map (D => D, En => Y(6), Clk => Clk, Res => Res, Q => R6);
    Reg7: Reg_4_bit port map (D => D, En => Y(7), Clk => Clk, Res => Res, Q => R7);
end Structural;
