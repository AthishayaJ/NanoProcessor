----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 01:00:24 PM
-- Design Name: 
-- Module Name: Instruction_Decoder - Behavioral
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

entity Instruction_Decoder is
    Port ( Instruction : in STD_LOGIC_VECTOR (11 downto 0);
           Reg_Check_Jump : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_En : out STD_LOGIC_VECTOR (2 downto 0);
           Load_Sel : out STD_LOGIC;
           Immediate_Val : out STD_LOGIC_VECTOR (3 downto 0);
           Reg_Sel_A : out STD_LOGIC_VECTOR (2 downto 0);
           Reg_Sel_B : out STD_LOGIC_VECTOR (2 downto 0);
           Add_Sub_Sel : out STD_LOGIC;
           Jump_Flag : out STD_LOGIC;
           Jump_Address : out STD_LOGIC_VECTOR (2 downto 0));
end Instruction_Decoder;

architecture Behavioral of Instruction_Decoder is
    signal Opcode : STD_LOGIC_VECTOR(1 downto 0);
begin
    Opcode <= Instruction(11 downto 10);
    
    process(Instruction, Reg_Check_Jump, Opcode)
    begin
        -- Default assignments to prevent latches
        Reg_En <= "000"; Load_Sel <= '0'; Immediate_Val <= "0000";
        Reg_Sel_A <= "000"; Reg_Sel_B <= "000"; Add_Sub_Sel <= '0';
        Jump_Flag <= '0'; Jump_Address <= "000";

        case Opcode is
            when "10" => -- MOVI R, d
                Reg_En <= Instruction(9 downto 7);
                Load_Sel <= '0'; -- Select immediate value
                Immediate_Val <= Instruction(3 downto 0);
            
            when "00" => -- ADD Ra, Rb
                Reg_En <= Instruction(9 downto 7);
                Load_Sel <= '1'; -- Select ALU output
                Reg_Sel_A <= Instruction(9 downto 7);
                Reg_Sel_B <= Instruction(6 downto 4);
                Add_Sub_Sel <= '0';
            
            when "01" => -- NEG R
                Reg_En <= Instruction(9 downto 7);
                Load_Sel <= '1'; -- Select ALU output
                Reg_Sel_A <= "000"; -- Hardcoded to R0 (which is 0)
                Reg_Sel_B <= Instruction(9 downto 7);
                Add_Sub_Sel <= '1'; -- Subtraction (0 - R)
            
            when "11" => -- JZR R, d
                Reg_Sel_A <= Instruction(9 downto 7); -- To check the register value
                if (Reg_Check_Jump = "0000") then
                    Jump_Flag <= '1';
                    Jump_Address <= Instruction(2 downto 0);
                end if;
                
            when others => null;
        end case;
    end process;
end Behavioral;
