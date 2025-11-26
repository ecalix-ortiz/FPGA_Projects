library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux2_5 is
    Port ( -- inputs
           a : in STD_LOGIC_VECTOR (4 downto 0);
           b : in STD_LOGIC_VECTOR (4 downto 0);
           sel : in STD_LOGIC;
           -- outputs
           f : out STD_LOGIC_VECTOR (4 downto 0));
end mux2_5;

architecture Behavioral of mux2_5 is
begin
    f <= a when (sel = '0') else b;
end Behavioral;