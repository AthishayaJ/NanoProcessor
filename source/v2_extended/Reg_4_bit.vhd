library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Reg_4_bit is
    Port ( D : in STD_LOGIC_VECTOR (3 downto 0); En, Clk, Res : in STD_LOGIC; Q : out STD_LOGIC_VECTOR (3 downto 0));
end Reg_4_bit;

architecture Structural of Reg_4_bit is
    component D_FF Port ( D, Res, Clk : in STD_LOGIC; Q, Qbar : out STD_LOGIC); end component;
    signal Q_sig, D_in : STD_LOGIC_VECTOR (3 downto 0);
begin
    D_in(0) <= (D(0) and En) or (Q_sig(0) and not En);
    D_in(1) <= (D(1) and En) or (Q_sig(1) and not En);
    D_in(2) <= (D(2) and En) or (Q_sig(2) and not En);
    D_in(3) <= (D(3) and En) or (Q_sig(3) and not En);
    FF0: D_FF port map (D => D_in(0), Res => Res, Clk => Clk, Q => Q_sig(0));
    FF1: D_FF port map (D => D_in(1), Res => Res, Clk => Clk, Q => Q_sig(1));
    FF2: D_FF port map (D => D_in(2), Res => Res, Clk => Clk, Q => Q_sig(2));
    FF3: D_FF port map (D => D_in(3), Res => Res, Clk => Clk, Q => Q_sig(3));
    Q <= Q_sig;
end Structural;
