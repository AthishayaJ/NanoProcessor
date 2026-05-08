----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 08:52:38 AM
-- Design Name: 
-- Module Name: Decoder_3_to_8 - Behavioral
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

entity Decoder_3_to_8 is
    Port ( I : in STD_LOGIC_VECTOR (2 downto 0);
           En : in STD_LOGIC;
           Y : out STD_LOGIC_VECTOR (7 downto 0));
end Decoder_3_to_8;

architecture Structural of Decoder_3_to_8 is
begin
    Y(0) <= En and (not I(2)) and (not I(1)) and (not I(0));
    Y(1) <= En and (not I(2)) and (not I(1)) and I(0);
    Y(2) <= En and (not I(2)) and I(1) and (not I(0));
    Y(3) <= En and (not I(2)) and I(1) and I(0);
    Y(4) <= En and I(2) and (not I(1)) and (not I(0));
    Y(5) <= En and I(2) and (not I(1)) and I(0);
    Y(6) <= En and I(2) and I(1) and (not I(0));
    Y(7) <= En and I(2) and I(1) and I(0);
end Structural;
