----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/23/2026 04:11:32 PM
-- Design Name: 
-- Module Name: DEMUX_124_Structural - Behavioral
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

entity DEMUX_124_Structural is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           Be : in STD_LOGIC;
           O : out STD_LOGIC_VECTOR (3 downto 0));
end DEMUX_124_Structural;

architecture Behavioral of DEMUX_124_Structural is

component haromEs is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           c : in STD_LOGIC;
           ki : out STD_LOGIC);
end component;

component nem is
    Port ( be : in STD_LOGIC;
           ki : out STD_LOGIC);
end component;

--inputs
signal sS0: STD_LOGIC;
signal sS1: STD_LOGIC;

begin

U1: nem port map(be => S(0), ki => sS0);
U2: nem port map(be => S(1), ki => sS1);

--a,b,c, ki
U3: haromEs port map(a => sS1, b => sS0, c => Be, ki => O(0));
U4: haromEs port map(a => sS1, b => S(0), c => Be, ki => O(1));
U5: haromEs port map(a => S(1), b => sS0, c => Be, ki => O(2));
U6: haromEs port map(a => S(1), b => S(0), c => Be, ki => O(3));


end Behavioral;
