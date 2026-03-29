----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/16/2026 05:30:42 PM
-- Design Name: 
-- Module Name: MUX421Adatfolyam - Behavioral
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

entity MUX421Adatfolyam is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           I : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC);
end MUX421Adatfolyam;

architecture Behavioral of MUX421Adatfolyam is

begin

O <= (I(0) and not(S(0)) and not(S(1))) or 
     (I(1) and S(0) and not(S(1))) or 
     (I(2) and not(S(0)) and S(1)) or 
     (I(3) and S(0) and S(1));

end Behavioral;
