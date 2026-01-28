----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/03/2025 06:24:27 PM
-- Design Name: 
-- Module Name: ID - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ID is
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
end ID;

architecture Behavioral of ID is

component REG_FILE is
    Port ( clk : in STD_LOGIC;
           en: in STD_LOGIC;
           ra1 : in STD_LOGIC_VECTOR (4 downto 0);
           ra2 : in STD_LOGIC_VECTOR (4 downto 0);
           wa : in STD_LOGIC_VECTOR (4 downto 0);
           wd : in STD_LOGIC_VECTOR (31 downto 0);
           regwr : in STD_LOGIC;
           rd1 : out STD_LOGIC_VECTOR (31 downto 0);
           rd2 : out STD_LOGIC_VECTOR (31 downto 0));
end component;

signal mux: std_logic_vector(4 downto 0);

begin

RF: REG_FILE port map (clk, en, Instruction(25 downto 21), Instruction(20 downto 16), WA, WD, RegWrt, RD1, RD2);

EXT_UNIT:process(ExtOp)
begin
    Ext_Imm(15 downto 0) <= Instruction(15 downto 0);
    if ExtOp = '1' then
        Ext_Imm(31 downto 16) <= (others => Instruction(15));
    else
        Ext_Imm(31 downto 16) <= (others => '0');
    end if;
end process;

func <= Instruction(5 downto 0);
sa <= Instruction(10 downto 6);

end Behavioral;
