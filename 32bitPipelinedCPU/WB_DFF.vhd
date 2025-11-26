library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity WB_DFF is
  Port (--inputs
        RegWrite, MemToReg, clk : in  std_logic;
        -- output
        Q : out std_logic_vector(1 downto 0));
end WB_DFF;

architecture Behavioral of WB_DFF is
begin
    process (clk)
    begin
        if (rising_edge(clk)) then
            Q <= RegWrite & MemToReg after 1ns;
        end if;
    end process;
end Behavioral;
