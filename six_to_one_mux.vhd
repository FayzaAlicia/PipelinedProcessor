library ieee;
use ieee.std_logic_1164.all;

entity six_to_one_mux is
    port (
        a, b, c, d, e, f : in std_logic;
        sel : in std_logic_vector(2 downto 0);
        y : out std_logic
    );
end entity;

architecture structural of six_to_one_mux is
    -- intermediate signals for mux levels
    signal mux0_out, mux1_out, mux2_out : std_logic;
    signal mux3_out, mux4_out : std_logic;
begin
    -- First layer (3 muxes): select between a/b, c/d, e/f
    mux0 : entity work.two_to_one_mux port map(a => a, b => b, sel => sel(0), y => mux0_out);
    mux1 : entity work.two_to_one_mux port map(a => c, b => d, sel => sel(0), y => mux1_out);
    mux2 : entity work.two_to_one_mux port map(a => e, b => f, sel => sel(0), y => mux2_out);

    -- Second layer (2 muxes): select between previous outputs
    mux3 : entity work.two_to_one_mux port map(a => mux0_out, b => mux1_out, sel => sel(1), y => mux3_out);
    mux4 : entity work.two_to_one_mux port map(a => mux2_out, b => '0',       sel => sel(1), y => mux4_out); -- dummy B input, only mux2 needed

    -- Third layer (1 mux): final selection
    mux5 : entity work.two_to_one_mux port map(a => mux3_out, b => mux4_out, sel => sel(2), y => y);
end architecture;
