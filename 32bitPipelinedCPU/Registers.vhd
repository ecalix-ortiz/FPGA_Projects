library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Registers is
    Port ( -- inputs
           inst : in std_logic_vector(31 downto 0);
           write_reg  : in std_logic_vector (4 downto 0);
           write_data : in std_logic_vector (31 downto 0);
           RegWrite   : in std_logic;
           -- outputs
           read_data_1: out STD_LOGIC_VECTOR (31 downto 0);
           read_data_2: out std_logic_vector (31 downto 0));
end Registers;

architecture Behavioral of Registers is
    type reg_file is array (0 to 31) of std_logic_vector (31 downto 0);
    signal reg : reg_file := (
    8 => X"00000000", -- t0
    9 => X"0000000B", -- t1
    10 => X"0000000E", -- t2
    16 => X"00000001", --s0
    17 => X"00000002", --s1
    18 => X"0000000A", --s2
    19 => X"00000000", --s3
    20 => X"00000001",--s4
    others => X"00000000"); -- fill each reg with X"00000000"
    signal read_reg_1 : std_logic_vector(4 downto 0) := "00000";
    signal read_reg_2 : std_logic_vector(4 downto 0) := "00000";
begin
    read_reg_1 <= inst(25 downto 21);
    read_reg_2 <= inst(20 downto 16);
    reg(to_integer(unsigned(write_reg))) <= write_data when RegWrite = '1';
    
    read_data_1 <= reg(to_integer(unsigned(read_reg_1)));
    read_data_2 <= reg(to_integer(unsigned(read_reg_2)));
    
end Behavioral;
