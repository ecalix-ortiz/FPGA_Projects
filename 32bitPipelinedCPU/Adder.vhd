library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Adder is
    Port ( -- inputs
           a: in std_logic_vector (31 downto 0);
           b: in std_logic_vector (31 downto 0);
           -- outputs
           f : out STD_LOGIC_VECTOR (31 downto 0));
end Adder;

architecture Behavioral of Adder is
begin
    f <= std_logic_vector (unsigned(a) + unsigned(b));
end Behavioral;
