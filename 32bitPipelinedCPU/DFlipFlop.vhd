library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- define entity
entity DFF_32 is
    Port ( -- inputs
           D   : in STD_LOGIC_VECTOR (31 downto 0);
           clk : in STD_LOGIC;
           -- outputs
           Q   : out STD_LOGIC_VECTOR (31 downto 0));
end DFF_32;

architecture Behavioral of DFF_32 is
begin
    process (clk)
    begin
        if (rising_edge(clk)) then
            Q <= D after 1ns;
        end if;
    end process;
end Behavioral;