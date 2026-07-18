library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

use IEEE.NUMERIC_STD.ALL;

entity Program_ROM is
    Port ( Mem_Sel : in STD_LOGIC_VECTOR (3 downto 0);
           Instruction : out STD_LOGIC_VECTOR (11 downto 0));
end Program_ROM;

architecture Behavioral of Program_ROM is
    type rom_type is array (0 to 15) of std_logic_vector(11 downto 0);
    constant ROM : rom_type := (
        "100010000100", -- 0:  MOVI R1, 4
        "100100000010", -- 1:  MOVI R2, 2
        "001110010000", -- 2:  ADD R7, R1   (R7 = 0 + 4 = 4)
        "001110101000", -- 3:  DIV R7, R2   (R7 = 4 / 2 = 2)
        "001110010101", -- 4:  MUL R7, R1   (R7 = 2 * 4 = 8)
        "001110100001", -- 5:  SUB R7, R2   (R7 = 8 - 2 = 6)
        "101110000010", -- 6:  MOVI R7,2
        "001110001011", -- 7:  POW2 R7      (R7 = 2^2 = 4)
        "001110010111", -- 8:  CMP R7, R1   (Compares 4 with 4. Turns Equal_LED ON!)
        "001110100011", -- 9:  OR R7, R2    (R7 = 0100 OR 0010 = 0110 = 6)
        "011110000000", -- 10: NEG R7       (R7 = -6)
        "001111110100", -- 11: XOR R7, R7   (R7 = -6 XOR -6 = 0. Turns Zero_LED ON!)
        "111110001100", -- 12: JZR R7, 12   (If R7 is 0, trap in infinite loop)
        "000000000000", -- 13: 
        "000000000000", -- 14: 
        "000000000000"  -- 15: 
    );
begin
    Instruction <= ROM(to_integer(unsigned(Mem_Sel)));
end Behavioral;
