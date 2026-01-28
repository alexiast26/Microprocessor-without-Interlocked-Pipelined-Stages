----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2025 06:33:34 PM
-- Design Name: 
-- Module Name: IFetch - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity IFetch is
    Port ( clk: in STD_LOGIC;
           en: in STD_LOGIC; 
           rst: in STD_LOGIC;
           JumpAdress : in STD_LOGIC_VECTOR (31 downto 0);
           BranchAdress : in STD_LOGIC_VECTOR (31 downto 0);
           Jump : in STD_LOGIC;
           PCSrc : in STD_LOGIC;
           PC4 : out STD_LOGIC_VECTOR (31 downto 0);
           Instruction : out STD_LOGIC_VECTOR (31 downto 0));
end IFetch;

architecture Behavioral of IFetch is

type mem_rom is array(0 to 63) of std_logic_vector(31 downto 0);
signal rom: mem_rom := (
    B"000010_00000_00010_0000000000000000",  	-- 08020000 - 0 - lw $2, 0($0) - luam elementul de la adresa 0 din memorie, capat 1 de interval
    B"000010_00000_00011_0000000000000100",		-- 08030004 - 1 -lw $3, 4($0) - luam elementul de la adresa 4 din memorie, capat 2 de interval
    B"000010_00000_00100_0000000000001000",		-- 08040008 - 2 - lw $4, 8($0) - luam elementul de la adresa 8 din memorie, nr de elemente de citit
    B"000001_00000_01010_0000000000000001",		-- 040A0001 - 3 - addi $10, $0, 1 - va fi folosit pentru comparare, ca sa ne ajute la beq
    B"000001_00000_00111_0000000000010000",		-- 04070010 - 4 - addi $7, $0, 16 - vom incepe cu elementele de la adresa 16
    B"000001_00000_00001_0000000000000000",		-- 04010000 - 5 - addi $1, $0, 0 - numaram cate val au fost adunate
    B"000000_00000_00000_00101_00000_000000",	-- 00002800 - 6 - add $5, $0, $0 - vom folosi pentru a aduna valorile care satisfac conditiile
    B"00000000000000000000000000000000",        -- 00000000 - 7 - no op
    B"000100_00001_00100_0000000000011001",		-- 10240010 - 8 - beq $1, $4, 25 - cand am citit n elemente, sarim pt a termina bucla
    B"00000000000000000000000000000000",        -- 00000000 - 9 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 10 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 11 - no op
    B"000010_00111_01000_0000000000000000",		-- 08E80000 - 12 - lw $8, 0($7) - citim elementele incepand cu adresa 16
    B"00000000000000000000000000000000",        -- 00000000 - 13 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 14 - no op
    B"000000_01000_00010_01001_00000_000111",	-- 01024807 - 15 - slt $9, $8, $2 - daca e mai mic ca primul capat, nu e bun
    B"00000000000000000000000000000000",        -- 00000000 - 16 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 17 - no op
    B"000100_01001_01010_0000000000001011",		-- 112A0003 - 18 - beq $9, $10, 11 - daca e mai mic ca primul capat vom merge la adresa urmatoare din mem, daca e mai mare sau egal, verificam celalat capat
    B"00000000000000000000000000000000",        -- 00000000 - 19 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 20 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 21 - no op
    B"000000_00011_01000_01001_00000_000111",	-- 00684807 - 22 - slt $9, $3, $8 - verificam capatul al doilea
    B"00000000000000000000000000000000",        -- 00000000 - 23 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 24 - no op
    B"000100_01001_01010_0000000000000100",		-- 112A0001 - 25 - beq $9, $10,  4- daca e mai mare ca al doilea capat vom merge la adresa urmatoare din memorie, daca e mai mic sau egal atunci se afla in interval si il adunam
    B"00000000000000000000000000000000",        -- 00000000 - 26 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 27 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 28 - no op
    B"000000_00101_01000_00101_00000_000000",	-- 00A82800 - 29 - add $5, $5, $8 - se aduna
    B"000001_00001_00001_0000000000000001", 	-- 04E70001 - 30 - addi $1, $1, 1 - crestem contorul
    B"000001_00111_00111_0000000000000001",		-- 04210001 - 31 - addi $7, $7, 1 - mergem la adresa urmatoare
    B"000111_00000000000000000000001000",		-- 1C000008 - 32 - j 8 - sarim la inceputul buclei
    B"00000000000000000000000000000000",        -- 00000000 - 33 - no op
    B"000011_00000_00101_0000000000001100",		-- 0C05000C - 34 - sw $5, 12($0) - dupa ce am terminat, scriem in memorie la adresa 12 rezultatul
    B"000010_00000_00110_0000000000001100",		-- 0806000C - 35 - lw $6, 12($0) - citim iar rezultatul intr-un registru
    B"00000000000000000000000000000000",        -- 00000000 - 36 - no op
    B"00000000000000000000000000000000",        -- 00000000 - 37 - no op
    B"000001_00110_00110_0000000000000011",		-- 04C60003 - 38 - addi $6, $6, 3 - adunam cu 3
    others => x"00000000"
);

signal mux1_out, mux2_out: std_logic_vector(31 downto 0);
signal pc_out: std_logic_vector(31 downto 0);
signal sum4: std_logic_vector(31 downto 0);
begin

PC: process(clk)
begin
    if rising_edge(clk) then
        if en = '1' then
            pc_out <= mux1_out;
        end if;
        if rst = '1' then
            pc_out <= x"00000000";
        end if;
    end if;
end process;

MEM:process(clk)
begin
    Instruction <= rom(conv_integer(pc_out(7 downto 2)));
end process;

sum4 <= pc_out + 4;

MUX1:process(Jump)
begin
    case Jump is
        when '1' => mux1_out <= JumpAdress;
        when '0' => mux1_out <= mux2_out;
    end case;
end process;

MUX2:process(PCSrc)
begin
    case PCSrc is
        when '0' => mux2_out <= sum4;
        when '1' => mux2_out <= BranchAdress;
    end case;
end process;

PC4 <= sum4;

end Behavioral;
