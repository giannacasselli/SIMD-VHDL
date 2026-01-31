library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_unsigned.all;

entity SIMD is
    Port (
        clk, Cin, reset, start : in std_logic;
        Sel : in std_logic_vector(2 downto 0);
        addr : in std_logic_vector(2 downto 0);
        segs : out std_logic_vector(6 downto 0);
        Cout1, Cout2, Cout3, Cout4 : out std_logic;
        mux : out std_logic_vector(7 downto 0)
    );
end SIMD;

architecture Behavioral of SIMD is

signal in1, in2, in3, in4, out1, out2, out3, out4 : std_logic_vector(3 downto 0); --stores alu inputs/results
signal c1, c2, c3, c4, sel_carry: std_logic; --intermediate logic
signal addr1, addr2, addr3, addr4: std_logic_vector(2 downto 0); --intermediate logic
signal s1, s2, s3, s4, s5 : std_logic_vector(2 downto 0); --intermediate logic
signal segments: std_logic_vector(31 downto 0);

attribute KEEP : string; --prevent vivado from optimizing
    attribute KEEP of addr1 : signal is "TRUE";
    attribute KEEP of addr2 : signal is "TRUE";
    attribute KEEP of addr3 : signal is "TRUE";
    attribute KEEP of addr4 : signal is "TRUE";


component ALU_4bit is
    port(
		A,B0 : in std_logic_vector(3 downto 0);
		Sel : in std_logic_vector(2 downto 0);
		Cin : in std_logic;
		Sout : out std_logic_vector(3 downto 0);
		Cout : out std_logic
	);
end component;

component ROM1 is
    port(
        addr : in std_logic_vector(2 downto 0);
        F : out std_logic_vector(3 downto 0)
        
	);
end component;

component ROM2 is
    port(
        addr : in std_logic_vector(2 downto 0);
        F : out std_logic_vector(3 downto 0)
    
	);
end component;

component ROM3 is
    port(
        addr : in std_logic_vector(2 downto 0);
        F : out std_logic_vector(3 downto 0)
        
	);
end component;

component ROM4 is
    port(
        addr : in std_logic_vector(2 downto 0);
        F : out std_logic_vector(3 downto 0)
        
	);
end component;

component Control is
    port(
        clk, reset, start : in std_logic;
        Cin_in : in std_logic;
        Sel_in : in std_logic_vector(2 downto 0);
        Cin_out : out std_logic;
        Sel_out : out std_logic_vector(2 downto 0)
    );
end component;

component seven_seg_mux is
    port(
		clk : in std_logic;
		bcd : in std_logic_vector(31 downto 0);
		segs : out std_logic_vector(6 downto 0);
		sel : out std_logic_vector (7 downto 0)
	);
end component;
begin
    addr1 <= addr;
    addr2 <= addr;
    addr3 <= addr;
    addr4 <= addr;
    control_unit : Control
        port map(
            clk => clk,
            reset => reset,
            start => start,
            Cin_in => Cin,
            Sel_in => Sel,
            Cin_out => sel_carry,
            Sel_out => s1
        );
    s2 <= s1;
    mem1 : ROM1
        port map(
            addr => addr1,
            F => in1
        );
    mem2 : ROM2
        port map(
            addr => addr2,
            F => in2
        );
    mem3 : ROM3
        port map(
            addr => addr3,
            F => in3
        );
    mem4 : ROM4
        port map(
            addr => addr4,
            F => in4
        );
    ALU1 : ALU_4bit
        port map(
            A => in1,
            B0 => in2,
            Sel => s2,
            Cin => sel_carry,
            Sout => out1,
            Cout => c1
        );
    s3 <= s2;
    ALU2 : ALU_4bit
        port map(
            A => in3,
            B0 => in4,
            Sel => s3,
            Cin => sel_carry,
            Sout => out2,
            Cout => c2
        );
   s4 <= s3;
   ALU3 : ALU_4bit
        port map(
            A => in1,
            B0 => in3,
            Sel => s4,
            Cin => sel_carry,
            Sout => out3,
            Cout => c3
        );
  s5 <= s4;
        
  ALU4 : ALU_4bit
        port map(
            A => in2,
            B0 => in4,
            Sel => s5,
            Cin => sel_carry,
            Sout => out4,
            Cout => c4
        );
    Cout1 <= c1;
    Cout2 <= c2;
    Cout3 <= c3;
    Cout4 <= c4;
    segments <= in1 & in2 & in3 &in4 & out1 & out2 & out3 & out4;

    
    Seg_Mux1 : seven_seg_mux
        port map(
            clk => clk,
            bcd => segments,
            segs => segs,
            sel => mux
        );
end Behavioral;
