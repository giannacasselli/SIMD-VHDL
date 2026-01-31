library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seven_seg_tb is
--  Port ( );
end seven_seg_tb;
architecture Behavioral of seven_seg_tb is

    component SIMD
        Port (
            clk, Cin, reset, start : in std_logic;
            Sel : in std_logic_vector(2 downto 0);
            addr : in std_logic_vector(2 downto 0);
            segs : out std_logic_vector(6 downto 0);
            Cout1, Cout2, Cout3, Cout4 : out std_logic;
            mux : out std_logic_vector(7 downto 0)
        );
    end component;
    constant period: time := 20ns;
    signal addr: std_logic_vector(2 downto 0) := "000";
    signal Cin : std_logic := '0';
    signal Sel : std_logic_vector(2 downto 0) := "000";
    signal segs: std_logic_vector(6 downto 0);
    signal mux: std_logic_vector(7 downto 0);
    signal Cout1, Cout2, Cout3, Cout4 : std_logic;
    signal clk: std_logic := '0';
    signal reset: std_logic := '0';
    signal start: std_logic :='1';

begin
    uut: SIMD port map(
        clk => clk,
        Cin => Cin,
        reset => reset,
        start => start,
        Sel => Sel,
        addr => addr,
        segs => segs,
        Cout1 => Cout1,
        Cout2 => Cout2,
        Cout3 => Cout3,
        Cout4 => Cout4,
        mux => mux
    );
    clk_proc: process
    begin
        while true loop
            clk <= '0';
            wait for period/2;
            clk <= '1';
            wait for period/2;
        end loop;
    end process;
    
    stim_proc: process
    begin
        reset <= '0';
        start <= '1';
        addr <= "000";
        Cin <= '0';
        Sel <= "000";
        wait for 20 ns;
        reset <= '0';
        
        --Test 1: 
        Sel <= "000"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "000"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "001"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "001"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "010"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "010"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "011"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "011"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "100"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "100"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "101"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "101"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "110"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "110"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "111"; Cin <= '0'; addr <= "000"; 
        wait for 5*period;
        
        Sel <= "111"; Cin <= '1'; addr <= "000"; 
        wait for 5*period;
    end process;
        


end Behavioral;
