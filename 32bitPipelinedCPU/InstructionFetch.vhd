library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity InstructionFetch is
  Port ( -- inputs
         PCSrc     : in std_logic; -- Program Counter Control signal
         SL2out    : in std_logic_vector(31 downto 0); -- Shift Left 2 output signal
         reset, clk: in std_logic;
         -- outputs
         instruction: out std_logic_vector (31 downto 0); -- instruction signal
         pc4        : out std_logic_vector (31 downto 0)); -- PC + 4 output signal
end InstructionFetch;

architecture Structural of InstructionFetch is
    component mux2 is
        Port ( -- inputs
               a    : in std_logic_vector (31 downto 0);
               b    : in std_logic_vector (31 downto 0);
               sel  : in std_logic;
               -- outputs
               f    : out std_logic_vector (31 downto 0));
    end component;
    component InstructionMemory
        Port ( -- inputs
               addr : in STD_LOGIC_VECTOR (31 downto 0);
               -- outputs
               inst : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component ProgramCounter
        Port ( -- inputs
               input: in std_logic_vector (31 downto 0);
               -- outputs
               output : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component Adder
        Port ( -- inputs
               a: in std_logic_vector (31 downto 0);
               b: in std_logic_vector (31 downto 0);
               -- outputs
               f : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component DFlipFlop
        Port ( D : in STD_LOGIC_VECTOR (31 downto 0);
           Q : out STD_LOGIC_VECTOR (31 downto 0);
           reset: in STD_LOGIC;
           clk : in STD_LOGIC);
    end component;
    -- extra signals needed for interconnections
    signal mx,pc,inst : std_logic_vector (31 downto 0);
    begin
        u1: mux2 port map (pc4, SL2out, PCSrc, mx);
        u2: ProgramCounter port map (mx, pc);
        u3: InstructionMemory port map (pc, inst);
        u4: Adder port map (pc, "4", pc4);
        u5: DFlipFlop port map (inst, instruction, reset, CLK);
    end Structural;
