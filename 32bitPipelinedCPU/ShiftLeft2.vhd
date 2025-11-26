library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ShiftLeft2 is
    Port ( -- input
           input : in std_logic_vector(31 downto 0);
           -- output
           output: out std_logic_vector(31 downto 0));
end ShiftLeft2;

architecture Behavioral of ShiftLeft2 is
begin
    output <= input(29 downto 0) & "00";
end Behavioral;
