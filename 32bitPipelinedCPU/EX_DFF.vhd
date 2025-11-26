library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity EX_DFF is
  Port (--inputs
        RegDst, ALUSrc, clk : in  std_logic;
        ALUOp : in std_logic_vector(3 downto 0);
        -- output
        Q : out std_logic_vector(5 downto 0));
end EX_DFF;

architecture Behavioral of EX_DFF is
begin
    process (clk)
    begin
        if (rising_edge(clk)) then
            Q <= RegDst & ALUSrc & ALUOp after 1ns;
        end if;
    end process;
end Behavioral;
