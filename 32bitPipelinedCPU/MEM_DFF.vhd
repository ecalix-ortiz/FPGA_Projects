library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MEM_DFF is
  Port (--inputs
        PCSrc, MemWrite, MemRead, clk : in  std_logic;
        -- output
        Q : out std_logic_vector(2 downto 0));
end MEM_DFF;

architecture Behavioral of MEM_DFF is
begin
    process (clk)
    begin
        if (rising_edge(clk)) then
            Q <= PCSrc & MemWrite & MemRead after 1ns;
        end if;
    end process;
end Behavioral;
