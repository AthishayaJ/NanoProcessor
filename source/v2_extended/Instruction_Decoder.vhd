library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Instruction_Decoder is
    Port ( Instruction : in STD_LOGIC_VECTOR (11 downto 0);
           Reg_Check_Jump : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_En : out STD_LOGIC_VECTOR (2 downto 0);
           Load_Sel : out STD_LOGIC;
           Immediate_Val : out STD_LOGIC_VECTOR (3 downto 0);
           Reg_Sel_A : out STD_LOGIC_VECTOR (2 downto 0);
           Reg_Sel_B : out STD_LOGIC_VECTOR (2 downto 0);
           ALU_Sel : out STD_LOGIC_VECTOR (3 downto 0);
           Jump_Flag : out STD_LOGIC;
           Jump_Address : out STD_LOGIC_VECTOR (3 downto 0));
end Instruction_Decoder;

architecture Behavioral of Instruction_Decoder is
    signal Opcode : STD_LOGIC_VECTOR(1 downto 0);
begin
    Opcode <= Instruction(11 downto 10);
    
    process(Instruction, Reg_Check_Jump, Opcode)
    begin
        Reg_En <= "000"; Load_Sel <= '0'; Immediate_Val <= "0000";
        Reg_Sel_A <= "000"; Reg_Sel_B <= "000"; 
        ALU_Sel <= "0000"; 
        Jump_Flag <= '0'; Jump_Address <= "0000";

        case Opcode is
            when "10" => -- MOVI R, d
                Reg_En <= Instruction(9 downto 7);
                Load_Sel <= '0'; Immediate_Val <= Instruction(3 downto 0);
                
            when "00" => -- ALU OP
                Reg_En <= Instruction(9 downto 7);
                Load_Sel <= '1'; 
                Reg_Sel_A <= Instruction(9 downto 7);
                Reg_Sel_B <= Instruction(6 downto 4);
                ALU_Sel <= Instruction(3 downto 0);
            
            when "01" => -- NEG R
                Reg_En <= Instruction(9 downto 7);
                Load_Sel <= '1'; 
                Reg_Sel_A <= "000"; 
                Reg_Sel_B <= Instruction(9 downto 7);
                ALU_Sel <= "0001";
            
            when "11" => -- JZR R, d
                Reg_Sel_A <= Instruction(9 downto 7);
                if (Reg_Check_Jump = "0000") then
                    Jump_Flag <= '1';
                    Jump_Address <= Instruction(3 downto 0);
                end if;
                
            when others => null;
        end case;
    end process;
end Behavioral;
