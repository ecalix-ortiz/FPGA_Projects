library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ControlUnit is
    Port ( -- inputs
           instruction    : in std_logic_vector (31 downto 0);
           zero     : in std_logic;
           -- outputs
           -- EX signals
           ALUSrc   : out std_logic;
           ALUOp    : out std_logic_vector (3 downto 0);
           RegDst   : out std_logic;
            -- MEM signals
           PCSrc   : out std_logic;
           MemWrite : out std_logic;
           MemRead  : out std_logic;
            -- WB signals
           MemToReg : out std_logic;
           RegWrite : out std_logic;
            -- other signals
           Jump      : out std_logic);
end ControlUnit;

architecture Behavioral of ControlUnit is
    signal data : std_logic_vector(11 downto 0);
begin
    -- add1 (RCA)
      data <= "100000000001" when (instruction(31 downto 26) = "000000" and
                                   instruction(5 downto 0)  = "100000") else
      -- sub
      "100000010001" when (instruction(31 downto 26) = "000000" and
                           instruction(5 downto 0)   = "100010") else
      -- AND
      "100000100001" when (instruction(31 downto 26) = "000000" and
                           instruction(5 downto 0)   = "100100") else
      -- OR
      "100000101001" when (instruction(31 downto 26) = "000000" and
                           instruction(5 downto 0)   = "100101") else
      -- NOR
      "100000111001" when (instruction(31 downto 26) = "000000" and
                           instruction(5 downto 0)   = "100111") else
      -- set on less than (slt)
      "100001010001" when (instruction(31 downto 26) = "000000" and
                           instruction(5 downto 0)   = "101010") else
      -- addi
      "000000000011" when instruction(31 downto 26) = "001000" else
      -- load word
      "000110000011" when instruction(31 downto 26) = "100011" else
      -- store word
      "000000000110" when instruction(31 downto 26) = "101011" else
--      -- branch on equal
--      "001000100000" when instruction(31 downto 26) = "000100" else
--      -- branch on not equal
--      "001000110010" when instruction(31 downto 26) = "000101" else
      -- jump
      "010000000000" when instruction(31 downto 26) = "000010" else
      -- otherwise
      (others =>'0');
    -- EX
    ALUSrc   <= data(1);
    ALUOp    <= data(6 downto 3);
    RegDst   <= data(11); -- destination another reg
    -- MEM
    PCSrc    <= data(9) AND Zero;
    MemWrite <= data(2);
    MemRead  <= data(8);
    -- WB
    RegWrite <= data(0);
    MemToReg <= data(7);
    jump     <= data(10);
end Behavioral;
