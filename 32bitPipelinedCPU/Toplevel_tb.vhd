library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Toplevel_tb is
end Toplevel_tb;

architecture Behavioral of Toplevel_tb is
    component TopLevel is
        port(clk : in std_logic);
    end component;
    signal clock  : std_logic := '0';
    constant num_cycles : integer := 10;
begin
    dut : TopLevel port map ( clk => clock );
    process
    begin
        for i in 1 to num_cycles loop
            clock <= not clock;
            wait for 5 ns;
            clock <= not clock;
            wait for 5 ns;
            -- clock period = 10 ns
        end loop;
    end process;
    
end Behavioral;
