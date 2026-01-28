----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/27/2025 07:10:49 PM
-- Design Name: 
-- Module Name: MPG - Behavioral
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
use Ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MPG is
    Port ( btn : in STD_LOGIC;
           clk : in STD_LOGIC;
           en : out STD_LOGIC);
end MPG;

architecture Behavioral of MPG is

signal cnt: std_logic_vector(15 downto 0);
signal q1, q2, q3: std_logic;

begin
en <= q2 and (not(q3));

--numarator
process(clk)
begin
    if clk'event and clk='1' then
        cnt <= cnt + 1;
     end if;
end process;

--regirstru 1 validat de poarta si
process(clk)
begin
    if clk'event and clk = '1' then
        if cnt(15 downto 0) = "1111111111111111" then  --16 de 1
            q1 <= btn;
        end if;
    end if;
end process;

-- registrele 1 si 2
process(clk)
begin
    if clk'event and clk = '1' then
        q2 <= q1;
        q3 <= q2;
    end if;
end process;

end Behavioral;
