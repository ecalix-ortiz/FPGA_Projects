library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
    Port ( -- inputs
           a : in std_logic_vector (31 downto 0);
           b : in std_logic_vector (31 downto 0);
           ALU_control : in std_logic_vector(3 downto 0);
           -- outputs
           f : out std_logic_vector (31 downto 0);
           zero : out std_logic);
end ALU;

architecture Behavioral of ALU is
    signal temp : std_logic_vector(31 downto 0);
begin
    temp <= 
        -- sub
        std_logic_vector(unsigned(a) - unsigned(b)) after 1ns when ALU_control = "0010" else
        -- AND
        a AND b after 1ns when ALU_control = "0100" else
        -- OR
        a OR b after 1ns when ALU_control = "0101" else
        -- NOR
        a NOR b after 1ns when ALU_control = "0111" else
        -- set on less than (slt)
        X"00000001" after 1ns when std_logic_vector(unsigned(a) - unsigned(b))<"0" and ALU_control = "1010" else
        X"00000000" after 1ns when std_logic_vector(unsigned(a) - unsigned(b))>="0" and ALU_control = "1010" else
        -- other cases
        (others => '0');
    zero <= '1' when (temp <= X"00000000") else '0';
    f <= temp;
end Behavioral;