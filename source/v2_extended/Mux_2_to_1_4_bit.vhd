library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mux_2_to_1_4_bit is
    Port ( D0, D1 : in STD_LOGIC_VECTOR (3 downto 0); Sel : in STD_LOGIC; Y : out STD_LOGIC_VECTOR (3 downto 0));
end Mux_2_to_1_4_bit;

architecture Dataflow of Mux_2_to_1_4_bit is
begin Y <= D0 when Sel = '0' else D1; end Dataflow;
