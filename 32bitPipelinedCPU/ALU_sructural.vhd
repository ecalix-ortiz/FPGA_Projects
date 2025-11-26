library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_structural is
    Port ( -- inputs
           in1 : in std_logic_vector (31 downto 0);
           in2 : in std_logic_vector (31 downto 0);
           cin : in std_logic;
           ALUOp : in std_logic_vector(3 downto 0);
           -- outputs
           output : out std_logic_vector (31 downto 0);
           cout   : out std_logic;
           zero   : out std_logic);
end ALU_structural;

architecture Structural of ALU_structural is
    component ALU is
        Port ( -- inputs
           a : in std_logic_vector (31 downto 0);
           b : in std_logic_vector (31 downto 0);
           ALU_control : in std_logic_vector(3 downto 0);
           -- outputs
           f : out std_logic_vector (31 downto 0);
           zero : out std_logic);
    end component;
    component thirtytwo_bit_rca is
        Port( -- inputs
            A: in STD_LOGIC_VECTOR (31 downto 0);
            B: in STD_LOGIC_VECTOR (31 downto 0);
            Carry_in: in STD_LOGIC;
            -- outputs
            Sum: out STD_LOGIC_VECTOR(31 downto 0);
            Carry_out: out STD_LOGIC );
    end component;
    component mux2 is
        Port ( -- inputs
           a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           sel : in STD_LOGIC;
           -- outputs
           f : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component ALUControl is
         Port ( ALUOp : in std_logic_vector(3 downto 0);
           choose : out std_logic );
    end component;
    
    signal x1,x2 : std_logic_vector(31 downto 0) := X"00000000";
    signal s : std_logic := '0';
begin
    RCA : thirtytwo_bit_rca port map (in1,in2,cin,x2,cout);
    A1 : ALU port map (in1,in2,ALUOp,x1,zero);
    MX : mux2 port map (x1,x2,s,output);
    ALUCnt : ALUControl port map (ALUOp,s);
end Structural;