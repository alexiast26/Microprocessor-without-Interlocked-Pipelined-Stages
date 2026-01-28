----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 07:10:00 PM
-- Design Name: 
-- Module Name: MEM - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MEM is
    Port ( clk: in STD_LOGIC;
           en: in STD_LOGIC;
           MemWrt : in STD_LOGIC;
           ALUResIn : in STD_LOGIC_VECTOR (31 downto 0);
           rd2 : in STD_LOGIC_VECTOR (31 downto 0);
           MemData : out STD_LOGIC_VECTOR (31 downto 0);
           ALUResOut : out STD_LOGIC_VECTOR (31 downto 0));
end MEM;

architecture Behavioral of MEM is
type ram_type is array(0 to 31) of std_logic_vector(31 downto 0);
signal ram: ram_type := (
    x"00000001", --
    x"00000002",
    x"00000003",
    x"00000004",
    x"0000000A",
    x"00000012",
    x"00000003",
    x"00000006",
    x"00000005", --
    x"00000004",
    x"00000003",
    x"00000003",
    x"00000001",
    x"00000001",
    x"00000002",
    x"00000001",
    x"00000001",
    x"0000000B",
    x"00000003",
    x"00000001",
    x"00000005",
    x"00000006",
    others => X"00000000"
    );

begin
ALUResOut <= ALUResIn;

process(clk)
    begin
        if rising_edge(clk) then
            if MemWrt = '1' and en = '1' then
                ram(conv_integer(ALUResIn)) <= rd2;
            end if;
       end if;
    end process;
    
MemData <= ram(conv_integer(ALUResIn));

end Behavioral;
