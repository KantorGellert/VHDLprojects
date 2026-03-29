----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/23/2026 03:25:13 PM
-- Design Name: 
-- Module Name: MUX421_behavioral - Behavioral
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

entity MUX421_behavioral is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           I : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC);
end MUX421_behavioral;

architecture Behavioral of MUX421_behavioral is

begin

process(I(0),I(1),I(2),I(3),S(0),S(1))

begin 
    case S is
        when "00" => O <=I(0);
        when "01" => O <=I(1);
        when "10" => O <=I(2);
        when "11" => O <=I(3);
        when others => O <= 'Z';
    end case;

end process;

end Behavioral;
