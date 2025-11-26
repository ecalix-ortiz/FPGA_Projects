library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity InstructionMemory is
    Port ( -- inputs
           addr : in STD_LOGIC_VECTOR (31 downto 0);
           -- outputs
           inst : out STD_LOGIC_VECTOR (31 downto 0));
end InstructionMemory;

architecture Behavioral of InstructionMemory is
    -- "to" is for big endian, "downto" is for little endian
    type rom is array (0 to 10000) of std_logic_vector (7 downto 0);
    constant rom_addr : rom := (
        -- instructions are byte-addressable, so any instructions are assigned by byte-sized words.
        -- sub $s2, $s1, $s3
        -- OP = "0000 00" Funct = "10 0010"
        0 => X"02",
        1 => X"33",
        2 => X"90",
        3 => X"22",
        -- and $t2, $s2, $t5
        -- OP = "0000 00" Funct = "10 0100"
        4 => X"02",
        5 => X"4D",
        6 => X"50",
        7 => X"24",
        -- or $t2, $s0, $t0
        -- OP = "0000 00" Funct = "10 0101"
        8 => X"02",
        9 => X"08",
        10 => X"50",
        11 => X"25",
        -- add1 $s3, $t1, $t0
        -- OP = "0000 00" Funct = "10 0000"
        12 => X"01",
        13 => X"28",
        14 => X"98",
        15 => X"20",
        -- lw $t3, 100($s2)
        -- OP = "1000 11"
        16 => X"8E",
        17 => X"4B",
        18 => X"00",
        19 => X"64",
        -- addi $s4, $t3, 200
        -- OP = "0010 00"
        20 => X"21",
        21 => X"74",
        22 => X"00",
        23 => X"C8",
        -- sw $t1, 100($t2)
        -- OP = "1010 11"
        24 => X"AD",
        25 => X"49",
        26 => X"00",
        27 => X"64",
        -- nor $t1, $s1, $t0
        -- OP = "0000 00" Funct = "10 0111"
        28 => X"02",
        29 => X"28",
        30 => X"48",
        31 => X"27",
        -- slt $t1, $s2, $s2
        -- OP = "0000 00" Funct = "10 1010"
        32 => X"02",
        33 => X"52",
        34 => X"48",
        35 => X"2A",
        -- j $2500
        -- OP = "0000 10"
        -- address 9472 in decimal
        36 => X"08",
        37 => X"00",
        38 => X"25",
        39 => X"00",
        -- test function located at addres X"002500" = 9472
        -- add1 $s3, $t1, $t0
        -- OP = "0000 00" Funct = "10 0000"
        9400 => X"01",
        9401 => X"28",
        9402 => X"98",
        9403 => X"20",
        
        --fill the rest with 0x00
        others => X"00" );
begin
    inst <= rom_addr(to_integer(unsigned(addr)))     &
            rom_addr(to_integer(unsigned(addr) + 1)) &
            rom_addr(to_integer(unsigned(addr) + 2)) &
            rom_addr(to_integer(unsigned(addr) + 3));
end Behavioral;
