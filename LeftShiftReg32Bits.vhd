library ieee;
use ieee.std_logic_1164.all;

entity LeftShiftReg32Bits is
    port (
        input_val  : in  std_logic_vector(31 downto 0);
        shift_amt  : in  std_logic_vector(2 downto 0);
        output_val : out std_logic_vector(31 downto 0)
    );
end entity;

architecture structural of LeftShiftReg32Bits is
    signal stage0, stage1, stage2 : std_logic_vector(31 downto 0);
    component two_to_one_mux
        port (
            a, b, sel : in std_logic;
            y         : out std_logic
        );
    end component;

begin
    mux0_0: two_to_one_mux port map(a => input_val(0), b => '0', sel => shift_amt(0), y => stage0(0));
    mux0_1: two_to_one_mux port map(a => input_val(1), b => input_val(0), sel => shift_amt(0), y => stage0(1));
    mux0_2: two_to_one_mux port map(a => input_val(2), b => input_val(1), sel => shift_amt(0), y => stage0(2));
    mux0_3: two_to_one_mux port map(a => input_val(3), b => input_val(2), sel => shift_amt(0), y => stage0(3));
    mux0_4: two_to_one_mux port map(a => input_val(4), b => input_val(3), sel => shift_amt(0), y => stage0(4));
    mux0_5: two_to_one_mux port map(a => input_val(5), b => input_val(4), sel => shift_amt(0), y => stage0(5));
    mux0_6: two_to_one_mux port map(a => input_val(6), b => input_val(5), sel => shift_amt(0), y => stage0(6));
    mux0_7: two_to_one_mux port map(a => input_val(7), b => input_val(6), sel => shift_amt(0), y => stage0(7));
    mux0_8: two_to_one_mux port map(a => input_val(8), b => input_val(7), sel => shift_amt(0), y => stage0(8));
    mux0_9: two_to_one_mux port map(a => input_val(9), b => input_val(8), sel => shift_amt(0), y => stage0(9));
    mux0_10: two_to_one_mux port map(a => input_val(10), b => input_val(9), sel => shift_amt(0), y => stage0(10));
    mux0_11: two_to_one_mux port map(a => input_val(11), b => input_val(10), sel => shift_amt(0), y => stage0(11));
    mux0_12: two_to_one_mux port map(a => input_val(12), b => input_val(11), sel => shift_amt(0), y => stage0(12));
    mux0_13: two_to_one_mux port map(a => input_val(13), b => input_val(12), sel => shift_amt(0), y => stage0(13));
    mux0_14: two_to_one_mux port map(a => input_val(14), b => input_val(13), sel => shift_amt(0), y => stage0(14));
    mux0_15: two_to_one_mux port map(a => input_val(15), b => input_val(14), sel => shift_amt(0), y => stage0(15));
    mux0_16: two_to_one_mux port map(a => input_val(16), b => input_val(15), sel => shift_amt(0), y => stage0(16));
    mux0_17: two_to_one_mux port map(a => input_val(17), b => input_val(16), sel => shift_amt(0), y => stage0(17));
    mux0_18: two_to_one_mux port map(a => input_val(18), b => input_val(17), sel => shift_amt(0), y => stage0(18));
    mux0_19: two_to_one_mux port map(a => input_val(19), b => input_val(18), sel => shift_amt(0), y => stage0(19));
    mux0_20: two_to_one_mux port map(a => input_val(20), b => input_val(19), sel => shift_amt(0), y => stage0(20));
    mux0_21: two_to_one_mux port map(a => input_val(21), b => input_val(20), sel => shift_amt(0), y => stage0(21));
    mux0_22: two_to_one_mux port map(a => input_val(22), b => input_val(21), sel => shift_amt(0), y => stage0(22));
    mux0_23: two_to_one_mux port map(a => input_val(23), b => input_val(22), sel => shift_amt(0), y => stage0(23));
    mux0_24: two_to_one_mux port map(a => input_val(24), b => input_val(23), sel => shift_amt(0), y => stage0(24));
    mux0_25: two_to_one_mux port map(a => input_val(25), b => input_val(24), sel => shift_amt(0), y => stage0(25));
    mux0_26: two_to_one_mux port map(a => input_val(26), b => input_val(25), sel => shift_amt(0), y => stage0(26));
    mux0_27: two_to_one_mux port map(a => input_val(27), b => input_val(26), sel => shift_amt(0), y => stage0(27));
    mux0_28: two_to_one_mux port map(a => input_val(28), b => input_val(27), sel => shift_amt(0), y => stage0(28));
    mux0_29: two_to_one_mux port map(a => input_val(29), b => input_val(28), sel => shift_amt(0), y => stage0(29));
    mux0_30: two_to_one_mux port map(a => input_val(30), b => input_val(29), sel => shift_amt(0), y => stage0(30));
    mux0_31: two_to_one_mux port map(a => input_val(31), b => input_val(30), sel => shift_amt(0), y => stage0(31));
    mux1_0: two_to_one_mux port map(a => stage0(0), b => '0', sel => shift_amt(1), y => stage1(0));
    mux1_1: two_to_one_mux port map(a => stage0(1), b => '0', sel => shift_amt(1), y => stage1(1));
    mux1_2: two_to_one_mux port map(a => stage0(2), b => stage0(0), sel => shift_amt(1), y => stage1(2));
    mux1_3: two_to_one_mux port map(a => stage0(3), b => stage0(1), sel => shift_amt(1), y => stage1(3));
    mux1_4: two_to_one_mux port map(a => stage0(4), b => stage0(2), sel => shift_amt(1), y => stage1(4));
    mux1_5: two_to_one_mux port map(a => stage0(5), b => stage0(3), sel => shift_amt(1), y => stage1(5));
    mux1_6: two_to_one_mux port map(a => stage0(6), b => stage0(4), sel => shift_amt(1), y => stage1(6));
    mux1_7: two_to_one_mux port map(a => stage0(7), b => stage0(5), sel => shift_amt(1), y => stage1(7));
    mux1_8: two_to_one_mux port map(a => stage0(8), b => stage0(6), sel => shift_amt(1), y => stage1(8));
    mux1_9: two_to_one_mux port map(a => stage0(9), b => stage0(7), sel => shift_amt(1), y => stage1(9));
    mux1_10: two_to_one_mux port map(a => stage0(10), b => stage0(8), sel => shift_amt(1), y => stage1(10));
    mux1_11: two_to_one_mux port map(a => stage0(11), b => stage0(9), sel => shift_amt(1), y => stage1(11));
    mux1_12: two_to_one_mux port map(a => stage0(12), b => stage0(10), sel => shift_amt(1), y => stage1(12));
    mux1_13: two_to_one_mux port map(a => stage0(13), b => stage0(11), sel => shift_amt(1), y => stage1(13));
    mux1_14: two_to_one_mux port map(a => stage0(14), b => stage0(12), sel => shift_amt(1), y => stage1(14));
    mux1_15: two_to_one_mux port map(a => stage0(15), b => stage0(13), sel => shift_amt(1), y => stage1(15));
    mux1_16: two_to_one_mux port map(a => stage0(16), b => stage0(14), sel => shift_amt(1), y => stage1(16));
    mux1_17: two_to_one_mux port map(a => stage0(17), b => stage0(15), sel => shift_amt(1), y => stage1(17));
    mux1_18: two_to_one_mux port map(a => stage0(18), b => stage0(16), sel => shift_amt(1), y => stage1(18));
    mux1_19: two_to_one_mux port map(a => stage0(19), b => stage0(17), sel => shift_amt(1), y => stage1(19));
    mux1_20: two_to_one_mux port map(a => stage0(20), b => stage0(18), sel => shift_amt(1), y => stage1(20));
    mux1_21: two_to_one_mux port map(a => stage0(21), b => stage0(19), sel => shift_amt(1), y => stage1(21));
    mux1_22: two_to_one_mux port map(a => stage0(22), b => stage0(20), sel => shift_amt(1), y => stage1(22));
    mux1_23: two_to_one_mux port map(a => stage0(23), b => stage0(21), sel => shift_amt(1), y => stage1(23));
    mux1_24: two_to_one_mux port map(a => stage0(24), b => stage0(22), sel => shift_amt(1), y => stage1(24));
    mux1_25: two_to_one_mux port map(a => stage0(25), b => stage0(23), sel => shift_amt(1), y => stage1(25));
    mux1_26: two_to_one_mux port map(a => stage0(26), b => stage0(24), sel => shift_amt(1), y => stage1(26));
    mux1_27: two_to_one_mux port map(a => stage0(27), b => stage0(25), sel => shift_amt(1), y => stage1(27));
    mux1_28: two_to_one_mux port map(a => stage0(28), b => stage0(26), sel => shift_amt(1), y => stage1(28));
    mux1_29: two_to_one_mux port map(a => stage0(29), b => stage0(27), sel => shift_amt(1), y => stage1(29));
    mux1_30: two_to_one_mux port map(a => stage0(30), b => stage0(28), sel => shift_amt(1), y => stage1(30));
    mux1_31: two_to_one_mux port map(a => stage0(31), b => stage0(29), sel => shift_amt(1), y => stage1(31));
    mux2_0: two_to_one_mux port map(a => stage1(0), b => '0', sel => shift_amt(2), y => stage2(0));
    mux2_1: two_to_one_mux port map(a => stage1(1), b => '0', sel => shift_amt(2), y => stage2(1));
    mux2_2: two_to_one_mux port map(a => stage1(2), b => '0', sel => shift_amt(2), y => stage2(2));
    mux2_3: two_to_one_mux port map(a => stage1(3), b => '0', sel => shift_amt(2), y => stage2(3));
    mux2_4: two_to_one_mux port map(a => stage1(4), b => stage1(0), sel => shift_amt(2), y => stage2(4));
    mux2_5: two_to_one_mux port map(a => stage1(5), b => stage1(1), sel => shift_amt(2), y => stage2(5));
    mux2_6: two_to_one_mux port map(a => stage1(6), b => stage1(2), sel => shift_amt(2), y => stage2(6));
    mux2_7: two_to_one_mux port map(a => stage1(7), b => stage1(3), sel => shift_amt(2), y => stage2(7));
    mux2_8: two_to_one_mux port map(a => stage1(8), b => stage1(4), sel => shift_amt(2), y => stage2(8));
    mux2_9: two_to_one_mux port map(a => stage1(9), b => stage1(5), sel => shift_amt(2), y => stage2(9));
    mux2_10: two_to_one_mux port map(a => stage1(10), b => stage1(6), sel => shift_amt(2), y => stage2(10));
    mux2_11: two_to_one_mux port map(a => stage1(11), b => stage1(7), sel => shift_amt(2), y => stage2(11));
    mux2_12: two_to_one_mux port map(a => stage1(12), b => stage1(8), sel => shift_amt(2), y => stage2(12));
    mux2_13: two_to_one_mux port map(a => stage1(13), b => stage1(9), sel => shift_amt(2), y => stage2(13));
    mux2_14: two_to_one_mux port map(a => stage1(14), b => stage1(10), sel => shift_amt(2), y => stage2(14));
    mux2_15: two_to_one_mux port map(a => stage1(15), b => stage1(11), sel => shift_amt(2), y => stage2(15));
    mux2_16: two_to_one_mux port map(a => stage1(16), b => stage1(12), sel => shift_amt(2), y => stage2(16));
    mux2_17: two_to_one_mux port map(a => stage1(17), b => stage1(13), sel => shift_amt(2), y => stage2(17));
    mux2_18: two_to_one_mux port map(a => stage1(18), b => stage1(14), sel => shift_amt(2), y => stage2(18));
    mux2_19: two_to_one_mux port map(a => stage1(19), b => stage1(15), sel => shift_amt(2), y => stage2(19));
    mux2_20: two_to_one_mux port map(a => stage1(20), b => stage1(16), sel => shift_amt(2), y => stage2(20));
    mux2_21: two_to_one_mux port map(a => stage1(21), b => stage1(17), sel => shift_amt(2), y => stage2(21));
    mux2_22: two_to_one_mux port map(a => stage1(22), b => stage1(18), sel => shift_amt(2), y => stage2(22));
    mux2_23: two_to_one_mux port map(a => stage1(23), b => stage1(19), sel => shift_amt(2), y => stage2(23));
    mux2_24: two_to_one_mux port map(a => stage1(24), b => stage1(20), sel => shift_amt(2), y => stage2(24));
    mux2_25: two_to_one_mux port map(a => stage1(25), b => stage1(21), sel => shift_amt(2), y => stage2(25));
    mux2_26: two_to_one_mux port map(a => stage1(26), b => stage1(22), sel => shift_amt(2), y => stage2(26));
    mux2_27: two_to_one_mux port map(a => stage1(27), b => stage1(23), sel => shift_amt(2), y => stage2(27));
    mux2_28: two_to_one_mux port map(a => stage1(28), b => stage1(24), sel => shift_amt(2), y => stage2(28));
    mux2_29: two_to_one_mux port map(a => stage1(29), b => stage1(25), sel => shift_amt(2), y => stage2(29));
    mux2_30: two_to_one_mux port map(a => stage1(30), b => stage1(26), sel => shift_amt(2), y => stage2(30));
    mux2_31: two_to_one_mux port map(a => stage1(31), b => stage1(27), sel => shift_amt(2), y => stage2(31));

    output_val <= stage2;
end architecture;