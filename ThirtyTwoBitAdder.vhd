LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY ThirtyTwoBitAdder IS
    PORT( 
        A, B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        CarryOut : OUT STD_LOGIC;
        AddORSub : IN STD_LOGIC;
        SumORDiff : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        enable : IN STD_LOGIC
    );
END ThirtyTwoBitAdder;

ARCHITECTURE rtl OF ThirtyTwoBitAdder IS

    SIGNAL int_Sum       : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL int_CarryOut  : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL int_b         : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL en            : STD_LOGIC;

    COMPONENT FullAdder
        PORT (
            i_CarryIn  : IN STD_LOGIC;
            i_Ai       : IN STD_LOGIC;
            i_Bi       : IN STD_LOGIC;
            o_Sum      : OUT STD_LOGIC;
            o_CarryOut : OUT STD_LOGIC;
            enable     : IN STD_LOGIC
        );
    END COMPONENT;

BEGIN

    en <= enable;

    -- Invert B based on AddORSub (XOR)
    int_b(0)  <= B(0)  XOR AddORSub;
    int_b(1)  <= B(1)  XOR AddORSub;
    int_b(2)  <= B(2)  XOR AddORSub;
    int_b(3)  <= B(3)  XOR AddORSub;
    int_b(4)  <= B(4)  XOR AddORSub;
    int_b(5)  <= B(5)  XOR AddORSub;
    int_b(6)  <= B(6)  XOR AddORSub;
    int_b(7)  <= B(7)  XOR AddORSub;
    int_b(8)  <= B(8)  XOR AddORSub;
    int_b(9)  <= B(9)  XOR AddORSub;
    int_b(10) <= B(10) XOR AddORSub;
    int_b(11) <= B(11) XOR AddORSub;
    int_b(12) <= B(12) XOR AddORSub;
    int_b(13) <= B(13) XOR AddORSub;
    int_b(14) <= B(14) XOR AddORSub;
    int_b(15) <= B(15) XOR AddORSub;
    int_b(16) <= B(16) XOR AddORSub;
    int_b(17) <= B(17) XOR AddORSub;
    int_b(18) <= B(18) XOR AddORSub;
    int_b(19) <= B(19) XOR AddORSub;
	 int_b(20) <= B(20) XOR AddORSub;
    int_b(21) <= B(21) XOR AddORSub;
    int_b(22) <= B(22) XOR AddORSub;
    int_b(23) <= B(23) XOR AddORSub;
    int_b(24) <= B(24) XOR AddORSub;
    int_b(25) <= B(25) XOR AddORSub;
    int_b(26) <= B(26) XOR AddORSub;
    int_b(27) <= B(27) XOR AddORSub;
    int_b(28) <= B(28) XOR AddORSub;
    int_b(29) <= B(29) XOR AddORSub;
    int_b(30) <= B(30) XOR AddORSub;
    int_b(31) <= B(31) XOR AddORSub;

    -- Instantiate all 20 FullAdders
    FA0: FullAdder PORT MAP(i_CarryIn => AddORSub, i_Ai => A(0), i_Bi => int_b(0), o_Sum => int_Sum(0), o_CarryOut => int_CarryOut(0), enable => en);
    FA1: FullAdder PORT MAP(i_CarryIn => int_CarryOut(0), i_Ai => A(1),  i_Bi => int_b(1),  o_Sum => int_Sum(1),  o_CarryOut => int_CarryOut(1),  enable => en);
    FA2: FullAdder PORT MAP(i_CarryIn => int_CarryOut(1), i_Ai => A(2),  i_Bi => int_b(2),  o_Sum => int_Sum(2),  o_CarryOut => int_CarryOut(2),  enable => en);
    FA3: FullAdder PORT MAP(i_CarryIn => int_CarryOut(2), i_Ai => A(3),  i_Bi => int_b(3),  o_Sum => int_Sum(3),  o_CarryOut => int_CarryOut(3),  enable => en);
    FA4: FullAdder PORT MAP(i_CarryIn => int_CarryOut(3), i_Ai => A(4),  i_Bi => int_b(4),  o_Sum => int_Sum(4),  o_CarryOut => int_CarryOut(4),  enable => en);
    FA5: FullAdder PORT MAP(i_CarryIn => int_CarryOut(4), i_Ai => A(5),  i_Bi => int_b(5),  o_Sum => int_Sum(5),  o_CarryOut => int_CarryOut(5),  enable => en);
    FA6: FullAdder PORT MAP(i_CarryIn => int_CarryOut(5), i_Ai => A(6),  i_Bi => int_b(6),  o_Sum => int_Sum(6),  o_CarryOut => int_CarryOut(6),  enable => en);
    FA7: FullAdder PORT MAP(i_CarryIn => int_CarryOut(6), i_Ai => A(7),  i_Bi => int_b(7),  o_Sum => int_Sum(7),  o_CarryOut => int_CarryOut(7),  enable => en);
    FA8: FullAdder PORT MAP(i_CarryIn => int_CarryOut(7), i_Ai => A(8),  i_Bi => int_b(8),  o_Sum => int_Sum(8),  o_CarryOut => int_CarryOut(8),  enable => en);
    FA9: FullAdder PORT MAP(i_CarryIn => int_CarryOut(8), i_Ai => A(9),  i_Bi => int_b(9),  o_Sum => int_Sum(9),  o_CarryOut => int_CarryOut(9),  enable => en);
    FA10: FullAdder PORT MAP(i_CarryIn => int_CarryOut(9), i_Ai => A(10), i_Bi => int_b(10), o_Sum => int_Sum(10), o_CarryOut => int_CarryOut(10), enable => en);
    FA11: FullAdder PORT MAP(i_CarryIn => int_CarryOut(10), i_Ai => A(11), i_Bi => int_b(11), o_Sum => int_Sum(11), o_CarryOut => int_CarryOut(11), enable => en);
    FA12: FullAdder PORT MAP(i_CarryIn => int_CarryOut(11), i_Ai => A(12), i_Bi => int_b(12), o_Sum => int_Sum(12), o_CarryOut => int_CarryOut(12), enable => en);
    FA13: FullAdder PORT MAP(i_CarryIn => int_CarryOut(12), i_Ai => A(13), i_Bi => int_b(13), o_Sum => int_Sum(13), o_CarryOut => int_CarryOut(13), enable => en);
    FA14: FullAdder PORT MAP(i_CarryIn => int_CarryOut(13), i_Ai => A(14), i_Bi => int_b(14), o_Sum => int_Sum(14), o_CarryOut => int_CarryOut(14), enable => en);
    FA15: FullAdder PORT MAP(i_CarryIn => int_CarryOut(14), i_Ai => A(15), i_Bi => int_b(15), o_Sum => int_Sum(15), o_CarryOut => int_CarryOut(15), enable => en);
    FA16: FullAdder PORT MAP(i_CarryIn => int_CarryOut(15), i_Ai => A(16), i_Bi => int_b(16), o_Sum => int_Sum(16), o_CarryOut => int_CarryOut(16), enable => en);
    FA17: FullAdder PORT MAP(i_CarryIn => int_CarryOut(16), i_Ai => A(17), i_Bi => int_b(17), o_Sum => int_Sum(17), o_CarryOut => int_CarryOut(17), enable => en);
    FA18: FullAdder PORT MAP(i_CarryIn => int_CarryOut(17), i_Ai => A(18), i_Bi => int_b(18), o_Sum => int_Sum(18), o_CarryOut => int_CarryOut(18), enable => en);
    FA19: FullAdder PORT MAP(i_CarryIn => int_CarryOut(18), i_Ai => A(19), i_Bi => int_b(19), o_Sum => int_Sum(19), o_CarryOut => int_CarryOut(19), enable => en);
	 FA20: FullAdder PORT MAP(i_CarryIn => int_CarryOut(19), i_Ai => A(20), i_Bi => int_b(20), o_Sum => int_Sum(20), o_CarryOut => int_CarryOut(20), enable => en);
	 FA21: FullAdder PORT MAP(i_CarryIn => int_CarryOut(20), i_Ai => A(21), i_Bi => int_b(21), o_Sum => int_Sum(21), o_CarryOut => int_CarryOut(21), enable => en);
	 FA22: FullAdder PORT MAP(i_CarryIn => int_CarryOut(21), i_Ai => A(22), i_Bi => int_b(22), o_Sum => int_Sum(22), o_CarryOut => int_CarryOut(22), enable => en);
	 FA23: FullAdder PORT MAP(i_CarryIn => int_CarryOut(22), i_Ai => A(23), i_Bi => int_b(23), o_Sum => int_Sum(23), o_CarryOut => int_CarryOut(23), enable => en);
	 FA24: FullAdder PORT MAP(i_CarryIn => int_CarryOut(23), i_Ai => A(24), i_Bi => int_b(24), o_Sum => int_Sum(24), o_CarryOut => int_CarryOut(24), enable => en);
	 FA25: FullAdder PORT MAP(i_CarryIn => int_CarryOut(24), i_Ai => A(25), i_Bi => int_b(25), o_Sum => int_Sum(25), o_CarryOut => int_CarryOut(25), enable => en);
	 FA26: FullAdder PORT MAP(i_CarryIn => int_CarryOut(25), i_Ai => A(26), i_Bi => int_b(26), o_Sum => int_Sum(26), o_CarryOut => int_CarryOut(26), enable => en);
	 FA27: FullAdder PORT MAP(i_CarryIn => int_CarryOut(26), i_Ai => A(27), i_Bi => int_b(27), o_Sum => int_Sum(27), o_CarryOut => int_CarryOut(27), enable => en);
	 FA28: FullAdder PORT MAP(i_CarryIn => int_CarryOut(27), i_Ai => A(28), i_Bi => int_b(28), o_Sum => int_Sum(28), o_CarryOut => int_CarryOut(28), enable => en);
	 FA29: FullAdder PORT MAP(i_CarryIn => int_CarryOut(28), i_Ai => A(29), i_Bi => int_b(29), o_Sum => int_Sum(29), o_CarryOut => int_CarryOut(29), enable => en);
	 FA30: FullAdder PORT MAP(i_CarryIn => int_CarryOut(29), i_Ai => A(30), i_Bi => int_b(30), o_Sum => int_Sum(30), o_CarryOut => int_CarryOut(30), enable => en);
	 FA31: FullAdder PORT MAP(i_CarryIn => int_CarryOut(30), i_Ai => A(31), i_Bi => int_b(31), o_Sum => int_Sum(31), o_CarryOut => int_CarryOut(31), enable => en);

    -- Final outputs
    CarryOut   <= int_CarryOut(31);
    SumORDiff  <= int_Sum;

END rtl;
