library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TB_ALU_4_bit is
-- Testbenches have no ports!
end TB_ALU_4_bit;

architecture Behavioral of TB_ALU_4_bit is

    -- Component perfectly matches your uploaded ALU_4_bit
    component ALU_4_bit
        Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
               B : in STD_LOGIC_VECTOR (3 downto 0);
               ALU_Sel : in STD_LOGIC_VECTOR (3 downto 0); 
               S : out STD_LOGIC_VECTOR (3 downto 0);
               Overflow : out STD_LOGIC;
               Zero : out STD_LOGIC;
               Equal_Flag : out STD_LOGIC;
               LessThan_Flag : out STD_LOGIC;
               GreaterThan_Flag : out STD_LOGIC);
    end component;

    -- Signals to drive inputs and read outputs
    signal A, B : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal ALU_Sel : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal S : STD_LOGIC_VECTOR (3 downto 0);
    signal Overflow, Zero, Equal_Flag, LessThan_Flag, GreaterThan_Flag : STD_LOGIC;

begin

    -- Wiring the testbench to your Advanced ALU
    UUT: ALU_4_bit port map (
        A => A, 
        B => B, 
        ALU_Sel => ALU_Sel, 
        S => S, 
        Overflow => Overflow, 
        Zero => Zero,
        Equal_Flag => Equal_Flag,
        LessThan_Flag => LessThan_Flag,
        GreaterThan_Flag => GreaterThan_Flag
    );

    stim_proc: process begin
        -- Give the system time to settle
        wait for 20 ns;
        
        -- Test 1: ADD (3 + 2 = 5)
        -- Expect: S = "0101", Zero = 0, Overflow = 0
        A <= "0011"; B <= "0010"; ALU_Sel <= "0000"; 
        wait for 20 ns;
        
        -- Test 2: SUB (7 - 4 = 3)
        -- Expect: S = "0011", Zero = 0, Overflow = 0
        A <= "0111"; B <= "0100"; ALU_Sel <= "0001"; 
        wait for 20 ns;
        
        -- Test 3: CMP - Equal Test (Compare 4 with 4)
        -- Expect: Equal_Flag = 1, others 0
        A <= "0100"; B <= "0100"; ALU_Sel <= "0111"; 
        wait for 20 ns;
        
        -- Test 4: CMP - LessThan Test (Compare 2 with 5)
        -- Expect: LessThan_Flag = 1, others 0
        A <= "0010"; B <= "0101"; ALU_Sel <= "0111"; 
        wait for 20 ns;

        -- Test 5: MUL (2 * 3 = 6)
        -- Expect: S = "0110", Zero = 0, Overflow = 0
        A <= "0010"; B <= "0011"; ALU_Sel <= "0101"; 
        wait for 20 ns;
        
        -- Test 6: DIV (6 / 2 = 3)
        -- Expect: S = "0011", Zero = 0, Overflow = 0
        A <= "0110"; B <= "0010"; ALU_Sel <= "1000"; 
        wait for 20 ns;
        
        -- Test 7: POW2 (Square of 2 = 4)
        -- Expect: S = "0100", Zero = 0, Overflow = 0
        A <= "0010"; B <= "0000"; ALU_Sel <= "1011"; 
        wait for 20 ns;
        
        -- Test 8: XOR (-2 XOR -2 = 0)
        -- Expect: S = "0000", Zero = 1
        A <= "1110"; B <= "1110"; ALU_Sel <= "0100"; 
        wait for 20 ns;

        -- Stop simulation
        wait;
    end process;
end Behavioral;