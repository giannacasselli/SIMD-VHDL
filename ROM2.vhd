library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
Use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity ROM2 is
    port(
        addr : in std_logic_vector(2 downto 0);
        F : out std_logic_vector(3 downto 0)
        
	);
end ROM2;

architecture Behavioral of ROM2 is
type addr_array is array (0 to 7) of STD_LOGIC_VECTOR(3 downto 0);
    constant addr_data : addr_array := (
        "0010", -- Address 0 stores 2
        "1001", -- Address 1 stores 9
        "1011", -- Address 2 stores 11
        "1100", -- Address 3 stores 12
        "0101", -- Address 4 stores 5
        "1101", -- Address 5 stores 13
        "0010", -- Address 6 stores 2
        "0000"  -- Address 7 stores 0
    );

begin
    F <= addr_data(TO_INTEGER(unsigned(addr)));
end Behavioral;
