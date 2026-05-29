library ieee;
use ieee.std_logic_1164.all;

entity three_to_one_mux is
    port (
        a, b, c : in std_logic;
        sel     : in std_logic_vector(1 downto 0);
        y       : out std_logic
    );
end entity;

architecture structural of three_to_one_mux is
    component two_to_one_mux
        port (
            a, b : in std_logic;
            sel  : in std_logic;
            y    : out std_logic
        );
    end component;

    signal s0 : std_logic;
begin
    -- First level: select between a and b
    mux0: two_to_one_mux port map(a => a, b => b, sel => sel(0), y => s0);

    -- Second level: select between output of first mux and c
    mux1: two_to_one_mux port map(a => s0, b => c, sel => sel(1), y => y);
end architecture;
