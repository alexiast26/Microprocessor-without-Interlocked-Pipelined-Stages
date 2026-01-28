----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 06:21:18 PM
-- Design Name: 
-- Module Name: EX - Behavioral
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
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity EX is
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
end EX;

architecture Behavioral of EX is
signal ALUCtrl: std_logic_vector(2 downto 0);
signal in1,in2,imm,result: std_logic_vector(31 downto 0);
signal mux: std_logic_vector(4 downto 0);
begin

ALUCONTROL:process(ALUOp, func)
begin
    case ALUOp is
        when "000" => 
            case func is
                when "000000" => ALUCtrl <= "000";  --adunare
                when "000001" => ALUCTRL <= "001";  -- scadere
                when "000010" => ALUCtrl <= "010";  -- shift left
                when "000011" => ALUCtrl <= "011";  -- shift right
                when "000100" => ALUCtrl <= "100";  -- and
                when "000101" => ALUCtrl <= "101";   -- or
                when "000110" => ALUCtrl <= "110";   -- xor
                when "000111" => ALUCtrl <= "111";   -- slt                
                when others => ALUCtrl <= "000";
            end case;
        when "001" => ALUCtrl <= "000"; -- addi, lw, sw
        when "010" => ALUCtrl <= "001"; -- scadere pt beq
        when "011" => ALUCtrl <= "100"; -- andi
        when "100" => ALUCtrl <= "101"; -- ori
        when others => ALUCtrl <= "000";
    end case;
end process;

MUX1:process(ALUSrc)
begin
    if ALUSrc = '0' then
        in2 <= rd2;
    else
        in2 <= Ext_Imm;
    end if;
end process;

in1 <= rd1;

ALU:process(ALUCtrl)
begin
    case ALUCtrl is
        when "000" => result <= in1 + in2;
        when "001" => result <= in1 - in2;
        when "010" => result <= to_stdlogicvector(to_bitvector(rd2)sll conv_integer (sa));
        when "011" => result <= to_stdlogicvector(to_bitvector(rd1)srl conv_integer (sa));
        when "100" => result <= in1 and in2;
        when "101" => result <= in1 or in2;
        when "111" => 
            if signed(in1) < signed(in2) then
                result <= x"00000001";
            else 
                result <= x"00000000";
            end if;
        when "110" =>  result <= in1 xor in2;
   end case;
end process;

Zero <= '1' when result = x"0000" else '0';

BRANCH:process
begin
    imm(31 downto 0) <= Ext_Imm(29 downto 0)&"00";
    BranchAddress <= pc4 + imm;
end process;

AluRes <= result;

MUX2:process(RegDst)
begin
    if RegDst = '0' then
        mux <= Instruction(9 downto 5);
    else
        mux <= Instruction(4 downto 0);
    end if;
end process;
WA <= mux;

end Behavioral;
