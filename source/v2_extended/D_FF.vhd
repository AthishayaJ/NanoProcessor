library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity D_FF is Port ( D, Res, Clk : in STD_LOGIC; Q, Qbar : out STD_LOGIC); end D_FF;
architecture Behavioral of D_FF is
begin
    process(Clk, Res) begin
        if (Res = '1') then Q <= '0'; Qbar <= '1';
        elsif rising_edge(Clk) then Q <= D; Qbar <= not D; end if;
    end process;
end Behavioral;
