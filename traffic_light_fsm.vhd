library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity traffic_light_fsm is
    generic (
        GREEN_TIME  : integer := 10;
        YELLOW_TIME : integer := 3
    );

    port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;

        -- North traffic light
        N_R : out STD_LOGIC;
        N_Y : out STD_LOGIC;
        N_G : out STD_LOGIC;

        -- East traffic light
        E_R : out STD_LOGIC;
        E_Y : out STD_LOGIC;
        E_G : out STD_LOGIC;

        -- South traffic light
        S_R : out STD_LOGIC;
        S_Y : out STD_LOGIC;
        S_G : out STD_LOGIC;

        -- West traffic light
        W_R : out STD_LOGIC;
        W_Y : out STD_LOGIC;
        W_G : out STD_LOGIC
    );
end traffic_light_fsm;


architecture Behavioral of traffic_light_fsm is

    -- FSM states
    type state_type is (
        NS_GREEN,
        NS_YELLOW,
        EW_GREEN,
        EW_YELLOW
    );

    signal current_state : state_type := NS_GREEN;

    -- Counter
    signal counter : integer := 0;

begin

    ----------------------------------------------------------------
    -- FSM STATE TRANSITION
    ----------------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then

            current_state <= NS_GREEN;
            counter <= 0;

        elsif rising_edge(clk) then

            case current_state is

                ----------------------------------------------------
                -- NORTH-SOUTH GREEN
                ----------------------------------------------------
                when NS_GREEN =>

                    if counter = GREEN_TIME - 1 then
                        counter <= 0;
                        current_state <= NS_YELLOW;
                    else
                        counter <= counter + 1;
                    end if;


                ----------------------------------------------------
                -- NORTH-SOUTH YELLOW
                ----------------------------------------------------
                when NS_YELLOW =>

                    if counter = YELLOW_TIME - 1 then
                        counter <= 0;
                        current_state <= EW_GREEN;
                    else
                        counter <= counter + 1;
                    end if;


                ----------------------------------------------------
                -- EAST-WEST GREEN
                ----------------------------------------------------
                when EW_GREEN =>

                    if counter = GREEN_TIME - 1 then
                        counter <= 0;
                        current_state <= EW_YELLOW;
                    else
                        counter <= counter + 1;
                    end if;


                ----------------------------------------------------
                -- EAST-WEST YELLOW
                ----------------------------------------------------
                when EW_YELLOW =>

                    if counter = YELLOW_TIME - 1 then
                        counter <= 0;
                        current_state <= NS_GREEN;
                    else
                        counter <= counter + 1;
                    end if;

            end case;

        end if;

    end process;


    ----------------------------------------------------------------
    -- OUTPUT LOGIC
    -- Moore FSM
    ----------------------------------------------------------------
    process(current_state)
    begin

        -- Default: ALL RED
        N_R <= '1';
        N_Y <= '0';
        N_G <= '0';

        E_R <= '1';
        E_Y <= '0';
        E_G <= '0';

        S_R <= '1';
        S_Y <= '0';
        S_G <= '0';

        W_R <= '1';
        W_Y <= '0';
        W_G <= '0';


        case current_state is

            --------------------------------------------------------
            -- NORTH + SOUTH GREEN
            --------------------------------------------------------
            when NS_GREEN =>

                N_R <= '0';
                N_G <= '1';

                S_R <= '0';
                S_G <= '1';


            --------------------------------------------------------
            -- NORTH + SOUTH YELLOW
            --------------------------------------------------------
            when NS_YELLOW =>

                N_R <= '0';
                N_Y <= '1';

                S_R <= '0';
                S_Y <= '1';


            --------------------------------------------------------
            -- EAST + WEST GREEN
            --------------------------------------------------------
            when EW_GREEN =>

                E_R <= '0';
                E_G <= '1';

                W_R <= '0';
                W_G <= '1';


            --------------------------------------------------------
            -- EAST + WEST YELLOW
            --------------------------------------------------------
            when EW_YELLOW =>

                E_R <= '0';
                E_Y <= '1';

                W_R <= '0';
                W_Y <= '1';

        end case;

    end process;

end Behavioral;