library ieee;
use ieee.std_logic_1164.all;

entity Two_One_MUX_5Bits is
    port (
        a, b : in std_logic_vector(4 downto 0);
        sel  : in std_logic;
        y    : out std_logic_vector(4 downto 0)
    );
end entity;

architecture structural of Two_One_MUX_5Bits is
    component two_to_one_mux
        port (
            a, b, sel : in std_logic;
            y         : out std_logic
        );
    end component;
begin
    bit0: two_to_one_mux port map(a => a(0), b => b(0), sel => sel, y => y(0));
    bit1: two_to_one_mux port map(a => a(1), b => b(1), sel => sel, y => y(1));
    bit2: two_to_one_mux port map(a => a(2), b => b(2), sel => sel, y => y(2));
    bit3: two_to_one_mux port map(a => a(3), b => b(3), sel => sel, y => y(3));
    bit4: two_to_one_mux port map(a => a(4), b => b(4), sel => sel, y => y(4));
end architecture;
