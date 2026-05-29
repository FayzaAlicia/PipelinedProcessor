library ieee;
use ieee.std_logic_1164.all;

entity Three_One_MUX_32Bits is
    port (
        a, b, c : in std_logic_vector(31 downto 0);
        sel     : in std_logic_vector(1 downto 0);
        y       : out std_logic_vector(31 downto 0)
    );
end entity;

architecture structural of Three_One_MUX_32Bits is
    component three_to_one_mux
        port (
            a, b, c : in std_logic;
            sel     : in std_logic_vector(1 downto 0);
            y       : out std_logic
        );
    end component;
begin
    bit0 : three_to_one_mux port map(a => a(0), b => b(0), c => c(0), sel => sel, y => y(0));
    bit1 : three_to_one_mux port map(a => a(1), b => b(1), c => c(1), sel => sel, y => y(1));
    bit2 : three_to_one_mux port map(a => a(2), b => b(2), c => c(2), sel => sel, y => y(2));
    bit3 : three_to_one_mux port map(a => a(3), b => b(3), c => c(3), sel => sel, y => y(3));
    bit4 : three_to_one_mux port map(a => a(4), b => b(4), c => c(4), sel => sel, y => y(4));
    bit5 : three_to_one_mux port map(a => a(5), b => b(5), c => c(5), sel => sel, y => y(5));
    bit6 : three_to_one_mux port map(a => a(6), b => b(6), c => c(6), sel => sel, y => y(6));
    bit7 : three_to_one_mux port map(a => a(7), b => b(7), c => c(7), sel => sel, y => y(7));
    bit8 : three_to_one_mux port map(a => a(8), b => b(8), c => c(8), sel => sel, y => y(8));
    bit9 : three_to_one_mux port map(a => a(9), b => b(9), c => c(9), sel => sel, y => y(9));
    bit10 : three_to_one_mux port map(a => a(10), b => b(10), c => c(10), sel => sel, y => y(10));
    bit11 : three_to_one_mux port map(a => a(11), b => b(11), c => c(11), sel => sel, y => y(11));
    bit12 : three_to_one_mux port map(a => a(12), b => b(12), c => c(12), sel => sel, y => y(12));
    bit13 : three_to_one_mux port map(a => a(13), b => b(13), c => c(13), sel => sel, y => y(13));
    bit14 : three_to_one_mux port map(a => a(14), b => b(14), c => c(14), sel => sel, y => y(14));
    bit15 : three_to_one_mux port map(a => a(15), b => b(15), c => c(15), sel => sel, y => y(15));
    bit16 : three_to_one_mux port map(a => a(16), b => b(16), c => c(16), sel => sel, y => y(16));
    bit17 : three_to_one_mux port map(a => a(17), b => b(17), c => c(17), sel => sel, y => y(17));
    bit18 : three_to_one_mux port map(a => a(18), b => b(18), c => c(18), sel => sel, y => y(18));
    bit19 : three_to_one_mux port map(a => a(19), b => b(19), c => c(19), sel => sel, y => y(19));
    bit20 : three_to_one_mux port map(a => a(20), b => b(20), c => c(20), sel => sel, y => y(20));
    bit21 : three_to_one_mux port map(a => a(21), b => b(21), c => c(21), sel => sel, y => y(21));
    bit22 : three_to_one_mux port map(a => a(22), b => b(22), c => c(22), sel => sel, y => y(22));
    bit23 : three_to_one_mux port map(a => a(23), b => b(23), c => c(23), sel => sel, y => y(23));
    bit24 : three_to_one_mux port map(a => a(24), b => b(24), c => c(24), sel => sel, y => y(24));
    bit25 : three_to_one_mux port map(a => a(25), b => b(25), c => c(25), sel => sel, y => y(25));
    bit26 : three_to_one_mux port map(a => a(26), b => b(26), c => c(26), sel => sel, y => y(26));
    bit27 : three_to_one_mux port map(a => a(27), b => b(27), c => c(27), sel => sel, y => y(27));
    bit28 : three_to_one_mux port map(a => a(28), b => b(28), c => c(28), sel => sel, y => y(28));
    bit29 : three_to_one_mux port map(a => a(29), b => b(29), c => c(29), sel => sel, y => y(29));
    bit30 : three_to_one_mux port map(a => a(30), b => b(30), c => c(30), sel => sel, y => y(30));
    bit31 : three_to_one_mux port map(a => a(31), b => b(31), c => c(31), sel => sel, y => y(31));

end architecture;