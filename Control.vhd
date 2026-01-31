library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Control is
    port(
        clk, reset, start : in std_logic;
        Cin_in : in std_logic;
        Sel_in : in std_logic_vector(2 downto 0);
        Cin_out : out std_logic;
        Sel_out : out std_logic_vector(2 downto 0)
    );
end Control;

architecture Behavioral of Control is
    -- Define FSM states
    type state_type is (IDLE, EXECUTE);
    signal state : state_type := IDLE;

begin
    --State transition logic
    process(clk, reset)
    begin
        if reset = '1' then
            state <= IDLE; -- Reset to idle state
        elsif rising_edge(clk) then
            case state is
                when IDLE =>
                    if start = '1' then -- Start when user input is given
                        state <= EXECUTE    ;
                    else
                        state<= IDLE;
                    end if;
                when EXECUTE =>
                    state <= IDLE; -- Execute operation and go to done
                when others =>
                    state <= IDLE;
            end case;
        end if;
    end process;

    -- Output logic based on state
    process(state, Cin_in, Sel_in)
    begin
        case state is
            when IDLE =>
                Cin_out <= '0';
                Sel_out <= (others => '0'); -- Set default values in idle state
            when EXECUTE =>
                Cin_out <= Cin_in; -- Pass inputs to ALU during execution
                Sel_out <= Sel_in;
            when others =>
                Cin_out <= '0';
                Sel_out <= (others => '0');
        end case;
    end process;
--    Sel_out <= Sel_in;
--    Cin_out <= Cin_in;


end Behavioral;
