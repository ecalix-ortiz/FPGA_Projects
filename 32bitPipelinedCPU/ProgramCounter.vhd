library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ProgramCounter is
    Port ( -- inputs
           input : in std_logic_vector (31 downto 0);
           clk   : in std_logic;
           -- outputs
           output : out STD_LOGIC_VECTOR (31 downto 0));
end ProgramCounter;

architecture Behavioral of ProgramCounter is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            output <= input after 1ns;
        end if;
    end process;
end Behavioral;
