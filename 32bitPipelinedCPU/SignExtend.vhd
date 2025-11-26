library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity SignExtend is
    Port ( -- inputs
           input : in std_logic_vector (15 downto 0);
           -- outputs
           output : out std_logic_vector (31 downto 0));
end SignExtend;

architecture Behavioral of SignExtend is
begin
    output <= X"0000" & input when (input(15)='0') 
        else X"FFFF" & input;
end Behavioral;