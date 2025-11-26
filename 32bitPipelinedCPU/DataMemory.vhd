library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DataMemory is
  Port ( -- inputs
         mem_addr : in std_logic_vector(31 downto 0);
         MemWrite : in std_logic;
         MemRead  : in std_logic;
         data_in  : in std_logic_vector(31 downto 0);
         -- output
         data_out : out std_logic_vector(31 downto 0));
end DataMemory;

architecture Behavioral of DataMemory is
    type mem_type is array (10000 downto 0) of std_logic_vector(31 downto 0); -- 2^30 words of signal
    signal mem: mem_type := (
    110 => X"000000BA",
    others => X"00000000");
begin
    process(MemWrite)
    begin
        if (MemWrite = '1') then
            mem(to_integer(unsigned(mem_addr))) <= data_in;
        end if;
    end process;
    data_out <= (mem(to_integer(unsigned(mem_addr)))) when MemRead = '1' else (others => '0');
end Behavioral;