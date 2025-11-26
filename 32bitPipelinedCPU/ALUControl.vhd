library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALUControl is
    Port ( ALUOp : in std_logic_vector(3 downto 0);
           choose : out std_logic );
end ALUControl;

architecture Behavioral of ALUControl is
begin
    -- if ALUOp is for adding, use the RCA, otherwise, use ALU.
    choose <= '1' when ALUOp = "0000" else '0';
end Behavioral;