library ieee;
use ieee.std_logic_1164.all;

entity Two_One_MUX_32Bits is
    port (
        a, b : in std_logic_vector(31 downto 0);
        sel  : in std_logic;
        y    : out std_logic_vector(31 downto 0)
    );
end entity;

architecture structural of Two_One_MUX_32Bits is
    component two_to_one_mux
        port (
            a, b, sel : in std_logic;
            y         : out std_logic
        );
    end component;
begin
    bit0 : two_to_one_mux port map(a => a(0), b => b(0), sel => sel, y => y(0));
    bit1 : two_to_one_mux port map(a => a(1), b => b(1), sel => sel, y => y(1));
    bit2 : two_to_one_mux port map(a => a(2), b => b(2), sel => sel, y => y(2));
    bit3 : two_to_one_mux port map(a => a(3), b => b(3), sel => sel, y => y(3));
    bit4 : two_to_one_mux port map(a => a(4), b => b(4), sel => sel, y => y(4));
    bit5 : two_to_one_mux port map(a => a(5), b => b(5), sel => sel, y => y(5));
    bit6 : two_to_one_mux port map(a => a(6), b => b(6), sel => sel, y => y(6));
    bit7 : two_to_one_mux port map(a => a(7), b => b(7), sel => sel, y => y(7));
    bit8 : two_to_one_mux port map(a => a(8), b => b(8), sel => sel, y => y(8));
    bit9 : two_to_one_mux port map(a => a(9), b => b(9), sel => sel, y => y(9));
    bit10: two_to_one_mux port map(a => a(10), b => b(10), sel => sel, y => y(10));
    bit11: two_to_one_mux port map(a => a(11), b => b(11), sel => sel, y => y(11));
    bit12: two_to_one_mux port map(a => a(12), b => b(12), sel => sel, y => y(12));
    bit13: two_to_one_mux port map(a => a(13), b => b(13), sel => sel, y => y(13));
    bit14: two_to_one_mux port map(a => a(14), b => b(14), sel => sel, y => y(14));
    bit15: two_to_one_mux port map(a => a(15), b => b(15), sel => sel, y => y(15));
    bit16: two_to_one_mux port map(a => a(16), b => b(16), sel => sel, y => y(16));
    bit17: two_to_one_mux port map(a => a(17), b => b(17), sel => sel, y => y(17));
    bit18: two_to_one_mux port map(a => a(18), b => b(18), sel => sel, y => y(18));
    bit19: two_to_one_mux port map(a => a(19), b => b(19), sel => sel, y => y(19));
    bit20: two_to_one_mux port map(a => a(20), b => b(20), sel => sel, y => y(20));
    bit21: two_to_one_mux port map(a => a(21), b => b(21), sel => sel, y => y(21));
    bit22: two_to_one_mux port map(a => a(22), b => b(22), sel => sel, y => y(22));
    bit23: two_to_one_mux port map(a => a(23), b => b(23), sel => sel, y => y(23));
    bit24: two_to_one_mux port map(a => a(24), b => b(24), sel => sel, y => y(24));
    bit25: two_to_one_mux port map(a => a(25), b => b(25), sel => sel, y => y(25));
    bit26: two_to_one_mux port map(a => a(26), b => b(26), sel => sel, y => y(26));
    bit27: two_to_one_mux port map(a => a(27), b => b(27), sel => sel, y => y(27));
    bit28: two_to_one_mux port map(a => a(28), b => b(28), sel => sel, y => y(28));
    bit29: two_to_one_mux port map(a => a(29), b => b(29), sel => sel, y => y(29));
    bit30: two_to_one_mux port map(a => a(30), b => b(30), sel => sel, y => y(30));
    bit31: two_to_one_mux port map(a => a(31), b => b(31), sel => sel, y => y(31));
end architecture;
