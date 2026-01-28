----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/27/2025 06:37:31 PM
-- Design Name: 
-- Module Name: test_env - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.std_logic_unsigned.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity test_env is
    Port ( clk : in STD_LOGIC;
           btn : in STD_LOGIC_VECTOR (4 downto 0);
           sw : in STD_LOGIC_VECTOR (15 downto 0);
           led : out STD_LOGIC_VECTOR (15 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           cat : out STD_LOGIC_VECTOR (6 downto 0)
           );
end test_env;


architecture Behavioral of test_env is

component MPG is
    Port ( btn : in STD_LOGIC;
           clk : in STD_LOGIC;
           en : out STD_LOGIC);
end component;

component SSD is
  Port ( clk: in std_logic;
         d0, d1, d2, d3, d4, d5, d6, d7: in std_logic_vector(3 downto 0);
         an : out STD_LOGIC_VECTOR (7 downto 0);  
         cat : out STD_LOGIC_VECTOR (6 downto 0));
end component;

component REG_FILE is
    Port ( clk : in STD_LOGIC;
           ra1 : in STD_LOGIC_VECTOR (4 downto 0);
           ra2 : in STD_LOGIC_VECTOR (4 downto 0);
           wa : in STD_LOGIC_VECTOR (4 downto 0);
           wd : in STD_LOGIC_VECTOR (31 downto 0);
           regwr : in STD_LOGIC;
           rd1 : out STD_LOGIC_VECTOR (31 downto 0);
           rd2 : out STD_LOGIC_VECTOR (31 downto 0));
end component;

component RAM is
    Port ( clk : in STD_LOGIC;
           we : in STD_LOGIC;
           addr : in STD_LOGIC_VECTOR (5 downto 0);
           di : in STD_LOGIC_VECTOR (31 downto 0);
           do : out STD_LOGIC_VECTOR (31 downto 0));
end component;

component IFetch is
    Port ( clk: in STD_LOGIC;
           en: in STD_LOGIC; 
           rst: in STD_LOGIC;
           JumpAdress : in STD_LOGIC_VECTOR (31 downto 0);
           BranchAdress : in STD_LOGIC_VECTOR (31 downto 0);
           Jump : in STD_LOGIC;
           PCSrc : in STD_LOGIC;
           PC4 : out STD_LOGIC_VECTOR (31 downto 0);
           Instruction : out STD_LOGIC_VECTOR (31 downto 0));
end component;

component UC is
    Port ( Instruction : in STD_LOGIC_VECTOR (5 downto 0);
           RegDst : out STD_LOGIC;
           ExtOp : out STD_LOGIC;
           AluSrc : out STD_LOGIC;
           Branch : out STD_LOGIC;
           Jump : out STD_LOGIC;
           AluOp : out STD_LOGIC_VECTOR (2 downto 0);
           MemWrt : out STD_LOGIC;
           MemToReg : out STD_LOGIC;
           RegWrt : out STD_LOGIC);
end component;

component ID is
    Port ( clk: in STD_LOGIC;
           en: in STD_LOGIC;
           RegWrt : in STD_LOGIC;
           Instruction : in STD_LOGIC_VECTOR (25 downto 0);
           ExtOp : in STD_LOGIC;
           WD : in STD_LOGIC_VECTOR (31 downto 0);
           WA : in STD_LOGIC_VECTOR (4 downto 0);
           RD1 : out STD_LOGIC_VECTOR (31 downto 0);
           RD2 : out STD_LOGIC_VECTOR (31 downto 0);
           Ext_Imm : out STD_LOGIC_VECTOR (31 downto 0);
           func : out STD_LOGIC_VECTOR(5 downto 0);
           sa : out STD_LOGIC_VECTOR(4 downto 0));
end component;

component EX is
    Port ( Instruction: STD_LOGIC_VECTOR (9 downto 0);
           rd1 : in STD_LOGIC_VECTOR (31 downto 0);
           rd2 : in STD_LOGIC_VECTOR (31 downto 0);
           ALUSrc : in STD_LOGIC;
           Ext_Imm : in STD_LOGIC_VECTOR (31 downto 0);
           sa : in STD_LOGIC_VECTOR (4 downto 0);
           func : in STD_LOGIC_VECTOR (5 downto 0);
           ALUOp : in STD_LOGIC_VECTOR(2 downto 0);
           RegDst: in STD_LOGIC;
           PC4 : in STD_LOGIC_VECTOR (31 downto 0);
           Zero : out STD_LOGIC;
           AluRes : out STD_LOGIC_VECTOR (31 downto 0);
           WA: out STD_LOGIC_VECTOR(4 downto 0);
           BranchAddress : out STD_LOGIC_VECTOR (31 downto 0));
end component;

component MEM is
    Port ( clk: in STD_LOGIC;
           en: in STD_LOGIC;
           MemWrt : in STD_LOGIC;
           ALUResIn : in STD_LOGIC_VECTOR (31 downto 0);
           rd2 : in STD_LOGIC_VECTOR (31 downto 0);
           MemData : out STD_LOGIC_VECTOR (31 downto 0);
           ALUResOut : out STD_LOGIC_VECTOR (31 downto 0));
end component;


signal cnt :std_logic_vector(5 downto 0);
signal btn_out1: std_logic;
signal outs: std_logic_vector(31 downto 0);
signal rd1, rd2: std_logic_vector(31 downto 0);
signal instr, pc4: std_logic_vector(31 downto 0);
signal Zero, PCSrc, RegDst, ExtOp, AluSrc, Branch, Jump, MemWrt, MemToReg, RegWrt: std_logic;
signal AluOp: std_logic_vector(2 downto 0);
signal wd, extImm, ALURes, ALUResOut, MemData: std_logic_vector(31 downto 0);
signal func: std_logic_vector(5 downto 0);
signal wa, sa: std_logic_vector(4 downto 0);
signal JumpAddress, BranchAddress: std_logic_vector(31 downto 0);

--semnale registrii
signal PC4_IF_ID, PC_ID_EX, Instruction_IF_ID, rd1_ID_EX,rd2_ID_EX, extImm_ID_EX: std_logic_vector(31 downto 0);
signal WB_ID_EX, WB_EX_MEM, M_ID_EX, M_EX_MEM, WB_MEM_WB: std_logic_vector(1 downto 0); -- la WB primul e pt MemtoReg, al doilea pt RegWrite, iar la M primul e pt MemWrite, al doilea e pt Branch
signal EX_ID_EX: std_logic_vector(4 downto 0);   --primii 3 pt aluop, al patrulea pt aluSrc, ultimul pt RegDst
signal muxRegDst_EX_MEM, muxRegDst_MEM_WB: std_logic_vector(4 downto 0);
signal instr20to11_ID_EX: std_logic_vector(9 downto 0);
signal instr10to0_ID_EX: std_logic_vector(10 downto 0);
signal branch_EX_MEM, rd2_EX_MEM, ALU_EX_MEM: std_logic_vector(31 downto 0);
signal zero_EX_MEM: std_logic;
signal memData_MEM_WB, aluResOut_MEM_WB: std_logic_vector(31 downto 0);


begin
MPG1: MPG port map (btn(0), clk, btn_out1);

PCSrc <= M_EX_MEM(1) and zero_EX_MEM;
JumpAddress <= PC4_IF_ID(31 downto 28) & Instruction_IF_ID(25 downto 0) & "00";

IFetch1: IFetch port map (clk, btn_out1, btn(1), JumpAddress, branch_EX_MEM, Jump, PCSrc, pc4, instr);
--wd <= rd1 + rd2;

IF_ID: process(clk, btn_out1)
begin
    if rising_edge(clk) and btn_out1 = '1' then
        PC4_IF_ID <= pc4;
        Instruction_IF_ID <= instr;
    end if;
end process;

ID1: ID port map (clk, btn_out1, WB_MEM_WB(1), Instruction_IF_ID(25 downto 0), ExtOp, wd, muxRegDst_MEM_WB, rd1, rd2, extImm, func, sa);
UC1: UC port map (Instruction_IF_ID(31 downto 26), RegDst, ExtOp, AluSrc, Branch, Jump, AluOP, MemWrt, MemToReg, RegWrt);

ID_EX:process(clk, btn_out1)
begin
    if rising_edge(clk) and btn_out1 = '1' then
        PC_ID_EX <= PC4_IF_ID;
        instr10to0_ID_EX(10 downto 6) <= sa;
        instr10to0_ID_EX(5 downto 0) <= func;
        instr20to11_ID_EX <= Instruction_IF_ID(20 downto 11);
        rd1_ID_EX <= rd1;
        rd2_ID_EX <= rd2;
        extImm_ID_EX <= extImm;
        WB_ID_EX(0) <= MemToReg;
        WB_ID_EX(1) <= RegWrt;
        M_ID_EX(0) <= MemWrt;
        M_ID_EX(1) <= Branch;
        EX_ID_EX(4 downto 2) <= AluOp;
        EX_ID_EX(1) <= ALUSrc;
        EX_ID_EX(0) <= RegDst;
    end if;
end process;

EX1: EX port map (instr20to11_ID_EX, rd1_ID_EX, rd2_ID_EX, EX_ID_EX(1), extImm_ID_EX, instr10to0_ID_EX(10 downto 6), instr10to0_ID_EX(5 downto 0), EX_ID_EX(4 downto 2), EX_ID_EX(0), PC_ID_EX, Zero, ALURes, wa, BranchAddress);

EX_MEM:process(clk, btn_out1)
begin
    if rising_edge(clk)and btn_out1 = '1' then
        branch_EX_MEM <= BranchAddress;
        rd2_EX_MEM <= rd2_ID_EX;
        ALU_EX_MEM <= ALUres;
        zero_EX_MEM <= Zero;
        muxRegDst_EX_MEM <= wa;
        WB_EX_MEM(0) <= WB_ID_EX(0);
        WB_EX_MEM(1) <= WB_ID_EX(1);
        M_EX_MEM(0) <= M_ID_EX(0);
        M_EX_MEM(1) <= M_ID_EX(1);
    end if;
end process;

MEM1: MEM port map (clk, btn_out1, M_EX_MEM(0), ALU_EX_MEM, rd2_EX_MEM, MemData, ALUResOut);

MEM_WB:process(clk, btn_out1)
begin
    if rising_edge(clk) and btn_out1 = '1' then
        memData_MEM_WB <= MemData;
        aluResOut_MEM_WB <= ALUResOut;
        WB_MEM_WB(0) <= WB_EX_MEM(0);
        WB_MEM_WB(1) <= WB_EX_MEM(1);
        muxRegDst_MEM_WB <= muxRegDst_EX_MEM;
    end if;
end process;

WB: process(WB_MEM_WB(0))
begin
    if WB_MEM_WB(0) = '1' then
        wd <= memData_MEM_WB;
    else
        wd <= aluResOut_MEM_WB;
    end if;   
end process;

process(sw)
begin
    case sw(7 downto 5) is
        when "000" => outs <= instr;
        when "001" => outs <= pc4 + 4;
        when "010" => outs <= rd1;
        when "011" => outs <= rd2;
        when "100" => outs <= extImm;
        when "101" => outs <= ALUResOut;
        when "110" => outs <= MemData;
        when "111" => outs <= wd;
    end case;
end process;

SSD1: SSD port map(clk, outs(3 downto 0), outs(7 downto 4), outs(11 downto 8), outs(15 downto 12), outs(19 downto 16), outs(23 downto 20), outs(27 downto 24), outs(31 downto 28), an, cat);

led(0) <= RegDst;
led(1) <= ExtOp;
led(2) <= AluSrc;
led(3) <= Branch;
led(4) <= Jump;
led(7 downto 5) <= AluOp;
led(8) <= MemWrt;
led(9) <= MemToReg;
led(10) <= RegWrt;

end Behavioral;
