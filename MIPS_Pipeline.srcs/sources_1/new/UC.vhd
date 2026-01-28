----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/03/2025 06:58:44 PM
-- Design Name: 
-- Module Name: UC - Behavioral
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

entity UC is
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
end UC;

architecture Behavioral of UC is
begin

process(Instruction)
begin
    RegDst <= '0';
    ExtOp <= '0';
    AluSrc <= '0';
    Branch <= '0';
    Jump <= '0';
    AluOp <= (others => '0');
    MemWrt <= '0';
    MemToReg <= '0';
    RegWrt <= '0';
    case Instruction is
        when "000000" => 
            RegDst <= '1';
            RegWrt <= '1';
       when "000001" => 
            RegWrt <= '1';
            AluSrc <= '1';
            ExtOP <= '1';
            AluOP <= "001";  -- +
       when "000010" => 
            RegWrt <= '1';
            AluSrc <= '1';
            ExtOp <= '1';
            MemToReg <= '1';
            AluOp <= "001";
       when "000011" => 
            AluSrc <= '1';
            ExtOp <= '1';
            MemWrt <= '1';
            AluOp <= "001";
       when "000100" => 
            ExtOp <= '1';
            AluOp <= "010"; --scadere
            Branch <= '1';
       when "000101" => 
            RegWrt <= '1';
            AluSrc <= '1';
            AluOP <= "011"; --and
       when "000110" => 
            RegWrt <= '1';
            AluSrc <= '1';
            AluOP <= "100"; --or
       when "000111" => 
            Jump <= '1';
       when others =>
            RegDst <= '0';
            ExtOp <= '0';
            AluSrc <= '0';
            Branch <= '0';
            Jump <= '0';
            AluOp <= (others => '0');
            MemWrt <= '0';
            MemToReg <= '0';
            RegWrt <= '0';
    end case;
end process;

end Behavioral;
