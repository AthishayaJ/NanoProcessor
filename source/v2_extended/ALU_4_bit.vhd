library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

use IEEE.NUMERIC_STD.ALL;

entity ALU_4_bit is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           ALU_Sel : in STD_LOGIC_VECTOR (3 downto 0); 
           S : out STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out STD_LOGIC;
           Zero : out STD_LOGIC;
           Equal_Flag : out STD_LOGIC;
           LessThan_Flag : out STD_LOGIC;
           GreaterThan_Flag : out STD_LOGIC);
end ALU_4_bit;

architecture Behavioral of ALU_4_bit is
begin
    process(A, B, ALU_Sel)
        variable A_sig : signed(3 downto 0);
        variable B_sig : signed(3 downto 0);
        variable Mul_Res : signed(7 downto 0);
        variable Temp_Out : STD_LOGIC_VECTOR(3 downto 0);
    begin
        A_sig := signed(A);
        B_sig := signed(B);
        Equal_Flag <= '0'; LessThan_Flag <= '0'; GreaterThan_Flag <= '0'; Overflow <= '0';
        Temp_Out := "0000";

        case ALU_Sel is
            when "0000" => -- ADD
                Temp_Out := std_logic_vector(A_sig + B_sig);
                if (A(3) = B(3)) and (Temp_Out(3) /= A(3)) then Overflow <= '1'; end if;
            when "0001" => -- SUB
                Temp_Out := std_logic_vector(A_sig - B_sig);
                if (A(3) /= B(3)) and (Temp_Out(3) /= A(3)) then Overflow <= '1'; end if;
            when "0010" => -- AND
                Temp_Out := A and B;
            when "0011" => -- OR
                Temp_Out := A or B;
            when "0100" => -- XOR
                Temp_Out := A xor B;
            when "0101" => -- MUL 
                Mul_Res := A_sig * B_sig;
                Temp_Out := std_logic_vector(Mul_Res(3 downto 0));
            when "0111" => -- CMP 
                Temp_Out := A; 
                if A_sig = B_sig then Equal_Flag <= '1';
                elsif A_sig < B_sig then LessThan_Flag <= '1';
                else GreaterThan_Flag <= '1'; end if;
            when "1000" => -- DIV
                if B_sig /= 0 then Temp_Out := std_logic_vector(A_sig / B_sig);
                else Overflow <= '1'; end if; 
            
            --when "1001" => -- SQRT 
            --   if A_sig <= 0 then Temp_Out := "0000";
            --    elsif A_sig < 4 then Temp_Out := "0001";
            --    else Temp_Out := "0010"; end if;
            when "1011" => -- POW2 
                Mul_Res := A_sig * A_sig;
                Temp_Out := std_logic_vector(Mul_Res(3 downto 0));
            when others => null;
        end case;
        
        S <= Temp_Out;
        if Temp_Out = "0000" then Zero <= '1'; else Zero <= '0'; end if;
    end process;
end Behavioral;
