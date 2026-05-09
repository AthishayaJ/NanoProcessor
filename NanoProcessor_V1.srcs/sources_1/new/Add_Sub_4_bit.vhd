----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 08:50:55 AM
-- Design Name: 
-- Module Name: Add_Sub_4_bit - Behavioral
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

entity Add_Sub_4_bit is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           Add_Sub_Sel : in STD_LOGIC;
           S : out STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out STD_LOGIC;
           Zero : out STD_LOGIC);
end Add_Sub_4_bit;

architecture Structural of Add_Sub_4_bit is
    component CLA_4_bit
        Port ( A, B : in STD_LOGIC_VECTOR (3 downto 0);
               C_in : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (3 downto 0);
               C_out : out STD_LOGIC);
    end component;
    
    signal B_XOR : STD_LOGIC_VECTOR (3 downto 0);
    signal Sum_out : STD_LOGIC_VECTOR (3 downto 0);
    signal C_out_sig : STD_LOGIC;
begin
    -- XOR logic for 2's complement if subtracting
    B_XOR(0) <= B(0) xor Add_Sub_Sel;
    B_XOR(1) <= B(1) xor Add_Sub_Sel;
    B_XOR(2) <= B(2) xor Add_Sub_Sel;
    B_XOR(3) <= B(3) xor Add_Sub_Sel;

    CLA1: CLA_4_bit port map (
        A => A, 
        B => B_XOR, 
        C_in => Add_Sub_Sel, 
        S => Sum_out, 
        C_out => C_out_sig
    );

    S <= Sum_out;
    Zero <= not (Sum_out(0) or Sum_out(1) or Sum_out(2) or Sum_out(3));
    
    -- Overflow = C_out XOR C3 (For CLA, C3 logic is implicit, so we approximate with MSB logic)
    Overflow <= (A(3) xor B_XOR(3) xor Sum_out(3) xor C_out_sig);
end Structural;
