----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/16/2026 05:23:10 PM
-- Design Name: 
-- Module Name: MUX421 - Behavioral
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

entity MUX421 is
    Port ( S : in STD_LOGIC_VECTOR (1 downto 0);
           I : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC);
end MUX421;

architecture Behavioral of MUX421 is

component haromEs is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           c : in STD_LOGIC;
           ki : out STD_LOGIC);
end component;

component negyVagy is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           c : in STD_LOGIC;
           d : in STD_LOGIC;
           ki : out STD_LOGIC);
end component;

component nem is
    Port ( be : in STD_LOGIC;
           ki : out STD_LOGIC);
end component;

--inputs
signal sS0: STD_LOGIC;
signal sS1: STD_LOGIC;
signal sO0: STD_LOGIC;
signal sO1: STD_LOGIC;
signal sO2: STD_LOGIC;
signal sO3: STD_LOGIC;

begin

-- be, ki
U1: nem port map(be => S(0), ki => sS0);
U2: nem port map(be => S(1), ki => sS1);

--a,b,c, ki
U3: haromEs port map(a => sS1, b => sS0, c => I(0), ki => sO0);
U4: haromEs port map(a => sS1, b => S(0), c => I(1), ki => sO1);
U5: haromEs port map(a => S(1), b => sS0, c => I(2), ki => sO2);
U6: haromEs port map(a => S(1), b => S(0), c => I(3), ki => sO3);

--a,b,c,d, ki
U7: negyVagy port map(a => sO0, b => sO1, c => sO2, d => sO3, ki => O);

end Behavioral;
