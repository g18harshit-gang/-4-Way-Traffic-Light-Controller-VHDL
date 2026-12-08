library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_traffic_light_fsm is
end tb_traffic_light_fsm;

architecture sim of tb_traffic_light_fsm is

    -- Clock
    constant CLK_PERIOD : time := 10 ns;

    signal clk   : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '1';

    -- North
    signal N_R, N_Y, N_G : STD_LOGIC;

    -- East
    signal E_R, E_Y, E_G : STD_LOGIC;

    -- South
    signal S_R, S_Y, S_G : STD_LOGIC;

    -- West
    signal W_R, W_Y, W_G : STD_LOGIC;

begin

    -- Clock generation
    clk <= not clk after CLK_PERIOD / 2;

    -- Device Under Test
    DUT : entity work.traffic_light_fsm

        generic map (
            GREEN_TIME  => 4,
            YELLOW_TIME => 2
        )

        port map (
            clk   => clk,
            reset => reset,

            N_R => N_R,
            N_Y => N_Y,
            N_G => N_G,

            E_R => E_R,
            E_Y => E_Y,
            E_G => E_G,

            S_R => S_R,
            S_Y => S_Y,
            S_G => S_G,

            W_R => W_R,
            W_Y => W_Y,
            W_G => W_G
        );


    -- Test sequence
    stimulus : process
    begin

        -- Keep reset active
        reset <= '1';

        wait for 20 ns;

        -- Release reset
        reset <= '0';

        -- Run simulation
        wait for 200 ns;

        -- Finish simulation
        report "Simulation completed successfully."
            severity note;

        wait;

    end process;

end sim;