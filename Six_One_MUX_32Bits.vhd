library ieee;
use ieee.std_logic_1164.all;

entity Six_One_MUX_32Bits is
    port (
        in0, in1, in2, in3, in4, in5 : in std_logic_vector(31 downto 0);
        sel : in std_logic_vector(2 downto 0);
        y : out std_logic_vector(31 downto 0)
    );
end entity;

architecture structural of Six_One_MUX_32Bits is
    component six_to_one_mux
        port (
            a, b, c, d, e, f : in std_logic;
            sel : in std_logic_vector(2 downto 0);
            y : out std_logic
        );
    end component;

begin
    bit0:  six_to_one_mux port map(a => in0(0),  b => in1(0),  c => in2(0),  d => in3(0),  e => in4(0),  f => in5(0),  sel => sel, y => y(0));
    bit1:  six_to_one_mux port map(a => in0(1),  b => in1(1),  c => in2(1),  d => in3(1),  e => in4(1),  f => in5(1),  sel => sel, y => y(1));
    bit2:  six_to_one_mux port map(a => in0(2),  b => in1(2),  c => in2(2),  d => in3(2),  e => in4(2),  f => in5(2),  sel => sel, y => y(2));
    bit3:  six_to_one_mux port map(a => in0(3),  b => in1(3),  c => in2(3),  d => in3(3),  e => in4(3),  f => in5(3),  sel => sel, y => y(3));
    bit4:  six_to_one_mux port map(a => in0(4),  b => in1(4),  c => in2(4),  d => in3(4),  e => in4(4),  f => in5(4),  sel => sel, y => y(4));
    bit5:  six_to_one_mux port map(a => in0(5),  b => in1(5),  c => in2(5),  d => in3(5),  e => in4(5),  f => in5(5),  sel => sel, y => y(5));
    bit6:  six_to_one_mux port map(a => in0(6),  b => in1(6),  c => in2(6),  d => in3(6),  e => in4(6),  f => in5(6),  sel => sel, y => y(6));
    bit7:  six_to_one_mux port map(a => in0(7),  b => in1(7),  c => in2(7),  d => in3(7),  e => in4(7),  f => in5(7),  sel => sel, y => y(7));
    bit8:  six_to_one_mux port map(a => in0(8),  b => in1(8),  c => in2(8),  d => in3(8),  e => in4(8),  f => in5(8),  sel => sel, y => y(8));
    bit9:  six_to_one_mux port map(a => in0(9),  b => in1(9),  c => in2(9),  d => in3(9),  e => in4(9),  f => in5(9),  sel => sel, y => y(9));
    bit10: six_to_one_mux port map(a => in0(10), b => in1(10), c => in2(10), d => in3(10), e => in4(10), f => in5(10), sel => sel, y => y(10));
    bit11: six_to_one_mux port map(a => in0(11), b => in1(11), c => in2(11), d => in3(11), e => in4(11), f => in5(11), sel => sel, y => y(11));
    bit12: six_to_one_mux port map(a => in0(12), b => in1(12), c => in2(12), d => in3(12), e => in4(12), f => in5(12), sel => sel, y => y(12));
    bit13: six_to_one_mux port map(a => in0(13), b => in1(13), c => in2(13), d => in3(13), e => in4(13), f => in5(13), sel => sel, y => y(13));
    bit14: six_to_one_mux port map(a => in0(14), b => in1(14), c => in2(14), d => in3(14), e => in4(14), f => in5(14), sel => sel, y => y(14));
    bit15: six_to_one_mux port map(a => in0(15), b => in1(15), c => in2(15), d => in3(15), e => in4(15), f => in5(15), sel => sel, y => y(15));
    bit16: six_to_one_mux port map(a => in0(16), b => in1(16), c => in2(16), d => in3(16), e => in4(16), f => in5(16), sel => sel, y => y(16));
    bit17: six_to_one_mux port map(a => in0(17), b => in1(17), c => in2(17), d => in3(17), e => in4(17), f => in5(17), sel => sel, y => y(17));
    bit18: six_to_one_mux port map(a => in0(18), b => in1(18), c => in2(18), d => in3(18), e => in4(18), f => in5(18), sel => sel, y => y(18));
    bit19: six_to_one_mux port map(a => in0(19), b => in1(19), c => in2(19), d => in3(19), e => in4(19), f => in5(19), sel => sel, y => y(19));
    bit20: six_to_one_mux port map(a => in0(20), b => in1(20), c => in2(20), d => in3(20), e => in4(20), f => in5(20), sel => sel, y => y(20));
    bit21: six_to_one_mux port map(a => in0(21), b => in1(21), c => in2(21), d => in3(21), e => in4(21), f => in5(21), sel => sel, y => y(21));
    bit22: six_to_one_mux port map(a => in0(22), b => in1(22), c => in2(22), d => in3(22), e => in4(22), f => in5(22), sel => sel, y => y(22));
    bit23: six_to_one_mux port map(a => in0(23), b => in1(23), c => in2(23), d => in3(23), e => in4(23), f => in5(23), sel => sel, y => y(23));
    bit24: six_to_one_mux port map(a => in0(24), b => in1(24), c => in2(24), d => in3(24), e => in4(24), f => in5(24), sel => sel, y => y(24));
    bit25: six_to_one_mux port map(a => in0(25), b => in1(25), c => in2(25), d => in3(25), e => in4(25), f => in5(25), sel => sel, y => y(25));
    bit26: six_to_one_mux port map(a => in0(26), b => in1(26), c => in2(26), d => in3(26), e => in4(26), f => in5(26), sel => sel, y => y(26));
    bit27: six_to_one_mux port map(a => in0(27), b => in1(27), c => in2(27), d => in3(27), e => in4(27), f => in5(27), sel => sel, y => y(27));
    bit28: six_to_one_mux port map(a => in0(28), b => in1(28), c => in2(28), d => in3(28), e => in4(28), f => in5(28), sel => sel, y => y(28));
    bit29: six_to_one_mux port map(a => in0(29), b => in1(29), c => in2(29), d => in3(29), e => in4(29), f => in5(29), sel => sel, y => y(29));
    bit30: six_to_one_mux port map(a => in0(30), b => in1(30), c => in2(30), d => in3(30), e => in4(30), f => in5(30), sel => sel, y => y(30));
    bit31: six_to_one_mux port map(a => in0(31), b => in1(31), c => in2(31), d => in3(31), e => in4(31), f => in5(31), sel => sel, y => y(31));
end architecture;
