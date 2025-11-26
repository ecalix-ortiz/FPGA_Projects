library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TopLevel is
    Port ( clk : in std_logic );
end TopLevel;

architecture Behavioral of TopLevel is
    --------------------------------------- COMPONENTS ---------------------------------------------
    component mux2 is
        Port ( -- inputs
           a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           sel : in STD_LOGIC;
           -- outputs
           f : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component ALU_structural is
           Port ( -- inputs
           in1 : in std_logic_vector (31 downto 0);
           in2 : in std_logic_vector (31 downto 0);
           cin : in std_logic;
           ALUOp : in std_logic_vector(3 downto 0);
           -- outputs
           output : out std_logic_vector (31 downto 0);
           cout   : out std_logic;
           zero   : out std_logic);
    end component;
    component Adder is
        Port ( -- inputs
           a: in std_logic_vector (31 downto 0);
           b: in std_logic_vector (31 downto 0);
           -- outputs
           f : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component ControlUnit is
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
    end component;
    component DFF_32 is
        Port ( -- inputs
           D   : in STD_LOGIC_VECTOR (31 downto 0);
           clk : in STD_LOGIC;
           -- outputs
           Q   : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component DataMemory is
        Port ( -- inputs
         mem_addr : in std_logic_vector(31 downto 0);
         MemWrite : in std_logic;
         MemRead  : in std_logic;
         data_in  : in std_logic_vector(31 downto 0);
         -- output
         data_out : out std_logic_vector(31 downto 0));
    end component;
    component EX_DFF is
        Port (--inputs
            RegDst, ALUSrc, clk : in  std_logic;
            ALUOp : in std_logic_vector(3 downto 0);
            -- output
            Q : out std_logic_vector(5 downto 0));
    end component;
    component InstructionMemory is
        Port ( -- inputs
           addr : in STD_LOGIC_VECTOR (31 downto 0);
           -- outputs
           inst : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component MEM_DFF is
        Port (--inputs
            PCSrc, MemWrite, MemRead, clk : in  std_logic;
            -- output
            Q : out std_logic_vector(2 downto 0));
    end component;
    component ProgramCounter is
        Port ( -- inputs
           input : in std_logic_vector (31 downto 0);
           clk   : in std_logic;
           -- outputs
           output : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    component Registers is
        Port ( -- inputs
           inst : in std_logic_vector(31 downto 0);
           write_reg  : in std_logic_vector (4 downto 0);
           write_data : in std_logic_vector (31 downto 0);
           RegWrite   : in std_logic;
           -- outputs
           read_data_1: out STD_LOGIC_VECTOR (31 downto 0);
           read_data_2: out std_logic_vector (31 downto 0));
    end component;
    component ShiftLeft2 is
        Port ( -- input
           input : in std_logic_vector(31 downto 0);
           -- output
           output: out std_logic_vector(31 downto 0));
    end component;
    component SignExtend is
        Port ( -- inputs
           input : in std_logic_vector (15 downto 0);
           -- outputs
           output : out std_logic_vector (31 downto 0));
    end component;
    component WB_DFF is
        Port (--inputs
            RegWrite, MemToReg, clk : in  std_logic;
            -- output
            Q : out std_logic_vector(1 downto 0));
    end component;
    component mux2_5 is
    Port ( -- inputs
           a : in STD_LOGIC_VECTOR (4 downto 0);
           b : in STD_LOGIC_VECTOR (4 downto 0);
           sel : in STD_LOGIC;
           -- outputs
           f : out STD_LOGIC_VECTOR (4 downto 0));
    end component;
    -------------------------------------CONTROL SIGNALS ---------------------------------------------
    -- EX signals
    signal ALUSrc   : std_logic;
    signal ALUOp    : std_logic_vector (3 downto 0);
    signal RegDst   : std_logic;
    -- MEM signals
    signal PCSrc    : std_logic;
    signal MemWrite : std_logic;
    signal MemRead  : std_logic;
    -- WB signals
    signal MemToReg : std_logic;
    signal RegWrite : std_logic;
    -- other contyrol signals
    signal Jump     : std_logic;
    signal Zero     : std_logic;
    signal cout     : std_logic;
    -------------------------------------CONTROL FLIPFLOPS-----------------------------------------
    signal WB1,WB2,WB3,WB4 : std_logic_vector(1 downto 0) := "00";
    signal MEM1,MEM2,MEM3  : std_logic_vector(2 downto 0) := "000";
    signal EX1,EX2         : std_logic_vector(5 downto 0) := "000000";
    -------------------------------------STRUCTURAL SIGNALS-----------------------------------------
    -- IF Section
    signal MX2PC,MX1PC,PC,PC4,I,J : std_logic_vector (31 downto 0) := X"00000000";
    -- ID Section
    signal IDFF,PC4DFF,SE,RD1,RD2: std_logic_vector (31 downto 0) := X"00000000";
    signal MXR : std_logic_vector (4 downto 0) := "00000";
    -- EX Section
    signal PC4DFF2,RD1DFF,RD2DFF,SEDFF,MXALU,SL,PC4IMM,AL : std_logic_vector(31 downto 0) := X"00000000";
    -- MEM Section
    signal PC4IMMDFF,ALUDFF,RD2DFF2,DM : std_logic_vector(31 downto 0) := X"00000000";
    -- WB Section
    signal DMDFF,ALUDFF2,WD : std_logic_vector(31 downto 0) := X"00000000";
begin
    -- Connecting control registers
--    WD1 : WB_DFF port map (RegWrite,MemToReg,clk,WB1);
--    WD2 : WB_DFF port map (WB1(1),WB1(0),clk,WB2);
--    WD3 : WB_DFF port map (WB2(1),WB2(0),clk,WB3);
--    WD4 : WB_DFF port map (WB3(1),WB3(0),clk,WB4);
--    WM1 : MEM_DFF port map (PCSrc,MemWrite,MemRead,clk,MEM1);
--    WM2 : MEM_DFF port map (MEM1(2),MEM1(1),MEM1(0),clk,MEM2);
--    WM3 : MEM_DFF port map (MEM2(2),MEM2(1),MEM2(0),clk,MEM3);
--    WE1 : EX_DFF port map (RegDst,ALUSrc,clk,ALUOp,EX1);
--    WE2 : EX_DFF port map (EX1(5),EX1(4),clk,EX1(3 downto 0),EX2);
    
    WD1 : WB_DFF port map (RegWrite,MemToReg,clk,WB1);
    WD2 : WB_DFF port map (WB1(1),WB1(0),clk,WB2);
    WD3 : WB_DFF port map (WB2(1),WB2(0),clk,WB3);
    WM1 : MEM_DFF port map (PCSrc,MemWrite,MemRead,clk,MEM1);
    WM2 : MEM_DFF port map (MEM1(2),MEM1(1),MEM1(0),clk,MEM2);
    WE1 : EX_DFF port map (RegDst,ALUSrc,clk,ALUOp,EX1);
    
    -- Connecting MUXes
--    M1 : mux2 port map (PC4DFF,PC4IMMDFF,MEM3(2),MX2PC);
    M2 : mux2 port map (MX2PC,J,Jump,MX1PC);
    M3 : mux2_5 port map (IDFF(20 downto 16),IDFF(15 downto 11),EX2(5),MXR);
    M4 : mux2 port map (RD2DFF,SEDFF,EX2(4),MXALU);
--    M5 : mux2 port map (DMDFF,ALUDFF2,WB4(0),WD);
    
    M1 : mux2 port map (PC4DFF,PC4IMMDFF,MEM2(2),MX2PC);
    M5 : mux2 port map (DMDFF,ALUDFF2,WB3(0),WD);
    -- Connecting D Flip Flops
    D1 : DFF_32 port map (PC4,clk,PC4DFF);
    D2 : DFF_32 port map (I,clk,IDFF);
    D3 : DFF_32 port map (PC4DFF,clk,PC4DFF2);
    D4 : DFF_32 port map (RD1,clk,RD1DFF);
    D5 : DFF_32 port map (RD2,clk,RD2DFF);
    D6 : DFF_32 port map (SE,clk,SEDFF);
    D7 : DFF_32 port map (PC4IMM,clk,PC4IMMDFF);
    D8 : DFF_32 port map (AL,clk,ALUDFF);
    D9 : DFF_32 port map (RD2DFF,clk,RD2DFF2);
    D10 : DFF_32 port map (DM,clk,DMDFF);
    D11 : DFF_32 port map (ALUDFF,clk,ALUDFF2);
    -- Connecting components
    PC1 : ProgramCounter port map (MX1PC,clk,PC);
    A1  : Adder port map (PC,std_logic_vector(to_unsigned(4,32)),PC4);
    SL1 : ShiftLeft2 port map ("000000"&I(25 downto 0),J);
--    R1  : Registers port map (IDFF, MXR, WD,WB4(1),RD1,RD2);
    SE1 : SignExtend port map (IDFF(15 downto 0),SE);
--    CNT1: ControlUnit port map (I,Zero,ALUSrc,ALUOp,RegDst,PCSrc,MemWrite,MemRead,MemToReg,RegWrite,Jump);
    SL2 : ShiftLeft2 port map (SEDFF,SL);
    A3  : ALU_structural port map (RD1DFF,MXALU,'0',ALUOp,AL,cout,Zero);
--    DM1 : DataMemory port map (ALUDFF,MEM3(1),MEM3(0),RD2DFF2,DM);
    IM1 : InstructionMemory port map (PC,I);
    -- testing with Control in 1 clock cycle delay
    R1  : Registers port map (IDFF, MXR, WD,WB3(1),RD1,RD2);
    CNT1: ControlUnit port map (IDFF,Zero,ALUSrc,ALUOp,RegDst,PCSrc,MemWrite,MemRead,MemToReg,RegWrite,Jump);
    DM1 : DataMemory port map (ALUDFF,MEM2(1),MEM2(0),RD2DFF2,DM);

end Behavioral;
