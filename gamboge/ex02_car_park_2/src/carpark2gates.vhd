library ieee;
use ieee.std_logic_1164.all;

entity Parking_Controller is
    generic (
        PARKING_CAPACITY : integer := 7
        );
    port (
        -- Clock and Reset
        clk : in std_logic;
        nrst : in std_logic;
        -- Entry Gate 1 Sensors
        sensor_A_Gin1 : in std_logic; -- Before barrier
        sensor_B_Gin1 : in std_logic; -- After barrier
        -- Entry Gate 2 Sensors
        sensor_A_Gin2 : in std_logic;
        sensor_B_Gin2 : in std_logic;
        -- Exit Gate 1 Sensors
        sensor_A_Gout1 : in std_logic;
        sensor_B_Gout1 : in std_logic;
        -- Exit Gate 2 Sensors
        sensor_A_Gout2 : in std_logic;
        sensor_B_Gout2 : in std_logic;
        -- Payment Interface
        payment_done : in std_logic;
        payment_accepted : out std_logic;
        payment_request : out std_logic;
        -- Barrier Controls
        barrier_Gin1 : out std_logic; -- '1' = open
        barrier_Gin2 : out std_logic;
        barrier_Gout1 : out std_logic;
        barrier_Gout2 : out std_logic;
        -- Visual Indicators
        Green_Light : out std_logic;
        Red_Light : out std_logic;
        display : out std_logic_vector(6 downto 0)
        );
end entity;

architecture Behavioral of Parking_Controller is

    -- Interconnecting Signals between FSM and Datapath
    signal car_count               : integer range 0 to PARKING_CAPACITY := 0;
    signal inc_Gin1, inc_Gin2      : std_logic;
    signal dec_Gout1, dec_Gout2    : std_logic;
    signal payment_accepted_Gout1  : std_logic;
    signal payment_accepted_Gout2  : std_logic;

begin

    -- FSM Entity Instantiation
    fsm_inst : entity work.fsm
        generic map (
            PARKING_CAPACITY => PARKING_CAPACITY
        )
        port map (
            clk                     => clk,
            nrst                    => nrst,
            sensor_A_Gin1           => sensor_A_Gin1,
            sensor_B_Gin1           => sensor_B_Gin1,
            sensor_A_Gin2           => sensor_A_Gin2,
            sensor_B_Gin2           => sensor_B_Gin2,
            sensor_A_Gout1          => sensor_A_Gout1,
            sensor_B_Gout1          => sensor_B_Gout1,
            sensor_A_Gout2          => sensor_A_Gout2,
            sensor_B_Gout2          => sensor_B_Gout2,
            car_count               => car_count,
            payment_done            => payment_done,
            barrier_Gin1            => barrier_Gin1,
            barrier_Gin2            => barrier_Gin2,
            barrier_Gout1           => barrier_Gout1,
            barrier_Gout2           => barrier_Gout2,
            payment_request         => payment_request,
            payment_accepted_Gout1 => payment_accepted_Gout1,
            payment_accepted_Gout2 => payment_accepted_Gout2,
            inc_Gin1                => inc_Gin1,
            inc_Gin2                => inc_Gin2,
            dec_Gout1                => dec_Gout1,
            dec_Gout2                => dec_Gout2
        );

end architecture Behavioral;