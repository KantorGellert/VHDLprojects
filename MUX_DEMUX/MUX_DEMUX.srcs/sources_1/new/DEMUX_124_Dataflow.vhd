----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/23/2026 03:50:09 PM
-- Design Name: 
-- Module Name: DEMUX_124_Dataflow - Behavioral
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

entity DEMUX_124_Dataflow is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           Be : in STD_LOGIC;
           O : out STD_LOGIC_VECTOR (3 downto 0));
end DEMUX_124_Dataflow;

architecture Behavioral of DEMUX_124_Dataflow is

begin

O(0) <= Be and (not(S(0)) and  not(S(1)));
O(1) <= Be and (S(0) and  not(S(1)));
O(2) <= Be and (not(S(0)) and  S(1));
O(3) <= Be and (S(0) and  S(1));


end Behavioral;
