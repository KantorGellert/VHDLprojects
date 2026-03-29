----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/23/2026 04:06:16 PM
-- Design Name: 
-- Module Name: DEMUX_124_behavioral - Behavioral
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

entity DEMUX_124_behavioral is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           Be : in STD_LOGIC;
           O : out STD_LOGIC_VECTOR (3 downto 0));
end DEMUX_124_behavioral;

architecture Behavioral of DEMUX_124_behavioral is

begin

process(Be, S)
begin
    case S is
        when "00" => O(0) <= Be;
        when "01" => O(1) <= Be;
        when "10" => O(2) <= Be;
        when "11" => O(3) <= Be;
        when others => O(0) <= 'Z';
end case;
end process;

end Behavioral;
