library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
Use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity ROM1 is
    generic(
        WIDTH : integer := 4);
    port(
        addr : in std_logic_vector(2 downto 0);
        F : out std_logic_vector(WIDTH-1 downto 0)
        
	);
end ROM1;

architecture Behavioral of ROM1 is
type addr_array is array (0 to 7) of STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    constant addr_data : addr_array := (
        "0110", -- Address 0 stores 6
        "1000", -- Address 1 stores 8
        "1010", -- Address 2 stores 10
        "1110", -- Address 3 stores 14
        "0011", -- Address 4 stores 3
        "0110", -- Address 5 stores 6
        "0000", -- Address 6 stores 0
        "0001"  -- Address 7 stores 1
    );

begin
    F <= addr_data(TO_INTEGER(unsigned(addr)));
end Behavioral;
