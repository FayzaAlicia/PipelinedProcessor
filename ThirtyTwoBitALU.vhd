LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY ThirtyTwoBitALU IS
    PORT(
        GReset, GClock, enable : IN STD_LOGIC;
		  ALUControl : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		  A, B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		  ALUResult : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
		  Zero : OUT STD_LOGIC
    );
END ThirtyTwoBitALU;

ARCHITECTURE RTL OF ThirtyTwoBitALU IS

	SIGNAL Add, Sub, ANDING, ORING, SLT, SetLessThan : STD_LOGIC;
	SIGNAL Result, Result1, Result2, Result3, Result4, Result5 : STD_LOGIC_VECTOR(31 DOWNTO 0);
	
	COMPONENT ThirtyTwoBitAdder
		PORT (
			A, B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		   CarryOut : OUT STD_LOGIC;
		   AddORSub : IN STD_LOGIC;
		   SumORDiff : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
		   enable : IN STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT ThirtyTwoBitComparator
		PORT(
			i_Ai, i_Bi : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
         o_GT, o_LT, o_EQ : OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT Five_One_MUX_32Bits
    PORT (
        a, b, c, d, e : in std_logic_vector(31 downto 0);
        add, sub, andop, orop, slt : in std_logic;
        y    : out std_logic_vector(31 downto 0)
    );
	END COMPONENT;
	
	BEGIN
		Add <= NOT ALUControl(3) AND NOT ALUControl(2) AND ALUControl(1) AND NOT ALUControl(0);
		Sub <= NOT ALUControl(3) AND ALUControl(2) AND ALUControl(1) AND NOT ALUControl(0);
		ANDING <= NOT ALUControl(3) AND NOT ALUControl(2) AND NOT ALUControl(1) AND NOT ALUControl(0);
		ORING <= NOT ALUControl(3) AND NOT ALUControl(2) AND NOT ALUControl(1) AND ALUControl(0);
		SLT <= NOT ALUControl(3) AND ALUControl(2) AND ALUControl(1) AND ALUControl(0);
		
		ADDER: ThirtyTwoBitAdder
		PORT MAP(
			A => A,
			B => B,
			AddORSub => '0',
			enable => Add,
			SumORDiff => Result1,
			CarryOut => open
	   );
		
		SUBTRACTOR: ThirtyTwoBitAdder
		PORT MAP(
			A => A,
			B => B,
			AddORSub => '1',
			enable => Sub,
			SumORDiff => Result2,
			CarryOut => open
	   );
		
		Result3(0)  <= A(0)  AND B(0)  AND ANDING;
		Result3(1)  <= A(1)  AND B(1)  AND ANDING;
		Result3(2)  <= A(2)  AND B(2)  AND ANDING;
		Result3(3)  <= A(3)  AND B(3)  AND ANDING;
		Result3(4)  <= A(4)  AND B(4)  AND ANDING;
		Result3(5)  <= A(5)  AND B(5)  AND ANDING;
		Result3(6)  <= A(6)  AND B(6)  AND ANDING;
		Result3(7)  <= A(7)  AND B(7)  AND ANDING;
		Result3(8)  <= A(8)  AND B(8)  AND ANDING;
		Result3(9)  <= A(9)  AND B(9)  AND ANDING;
		Result3(10) <= A(10) AND B(10) AND ANDING;
		Result3(11) <= A(11) AND B(11) AND ANDING;
		Result3(12) <= A(12) AND B(12) AND ANDING;
		Result3(13) <= A(13) AND B(13) AND ANDING;
		Result3(14) <= A(14) AND B(14) AND ANDING;
		Result3(15) <= A(15) AND B(15) AND ANDING;
		Result3(16) <= A(16) AND B(16) AND ANDING;
		Result3(17) <= A(17) AND B(17) AND ANDING;
		Result3(18) <= A(18) AND B(18) AND ANDING;
		Result3(19) <= A(19) AND B(19) AND ANDING;
		Result3(20) <= A(20) AND B(20) AND ANDING;
		Result3(21) <= A(21) AND B(21) AND ANDING;
		Result3(22) <= A(22) AND B(22) AND ANDING;
		Result3(23) <= A(23) AND B(23) AND ANDING;
		Result3(24) <= A(24) AND B(24) AND ANDING;
		Result3(25) <= A(25) AND B(25) AND ANDING;
		Result3(26) <= A(26) AND B(26) AND ANDING;
		Result3(27) <= A(27) AND B(27) AND ANDING;
		Result3(28) <= A(28) AND B(28) AND ANDING;
		Result3(29) <= A(29) AND B(29) AND ANDING;
		Result3(30) <= A(30) AND B(30) AND ANDING;
		Result3(31) <= A(31) AND B(31) AND ANDING;

		
		Result4(0)  <= (A(0)  OR B(0))  AND ORING;
		Result4(1)  <= (A(1)  OR B(1))  AND ORING;
		Result4(2)  <= (A(2)  OR B(2))  AND ORING;
		Result4(3)  <= (A(3)  OR B(3))  AND ORING;
		Result4(4)  <= (A(4)  OR B(4))  AND ORING;
		Result4(5)  <= (A(5)  OR B(5))  AND ORING;
		Result4(6)  <= (A(6)  OR B(6))  AND ORING;
		Result4(7)  <= (A(7)  OR B(7))  AND ORING;
		Result4(8)  <= (A(8)  OR B(8))  AND ORING;
		Result4(9)  <= (A(9)  OR B(9))  AND ORING;
		Result4(10) <= (A(10) OR B(10)) AND ORING;
		Result4(11) <= (A(11) OR B(11)) AND ORING;
		Result4(12) <= (A(12) OR B(12)) AND ORING;
		Result4(13) <= (A(13) OR B(13)) AND ORING;
		Result4(14) <= (A(14) OR B(14)) AND ORING;
		Result4(15) <= (A(15) OR B(15)) AND ORING;
		Result4(16) <= (A(16) OR B(16)) AND ORING;
		Result4(17) <= (A(17) OR B(17)) AND ORING;
		Result4(18) <= (A(18) OR B(18)) AND ORING;
		Result4(19) <= (A(19) OR B(19)) AND ORING;
		Result4(20) <= (A(20) OR B(20)) AND ORING;
		Result4(21) <= (A(21) OR B(21)) AND ORING;
		Result4(22) <= (A(22) OR B(22)) AND ORING;
		Result4(23) <= (A(23) OR B(23)) AND ORING;
		Result4(24) <= (A(24) OR B(24)) AND ORING;
		Result4(25) <= (A(25) OR B(25)) AND ORING;
		Result4(26) <= (A(26) OR B(26)) AND ORING;
		Result4(27) <= (A(27) OR B(27)) AND ORING;
		Result4(28) <= (A(28) OR B(28)) AND ORING;
		Result4(29) <= (A(29) OR B(29)) AND ORING;
		Result4(30) <= (A(30) OR B(30)) AND ORING;
		Result4(31) <= (A(31) OR B(31)) AND ORING;

		
		SetOnLessThan: ThirtyTwoBitComparator
		PORT MAP(
			i_Ai => A,
			i_Bi => B,
			o_GT => OPEN,
			o_LT => SetLessThan,
			o_EQ => OPEN
	   );
		
		Result5 <= "0000000000000000000000000000000" & SetLessThan;
		
		FinalResult: Five_One_MUX_32Bits
		PORT MAP(
			a => Result1,     
			b => Result2, 
			c => Result3,
			d => Result4,
			e => Result5,
			add => Add,
			sub => Sub,
			andop => ANDING,
			orop => ORING,
			slt => SLT,
			y => Result
	   ); 
		
		ZeroCheck: ThirtyTwoBitComparator
		PORT MAP(
			i_Ai => Result,
			i_Bi => "00000000000000000000000000000000",
			o_GT => OPEN,
			o_LT => OPEN,
			o_EQ => Zero
	   );
		
		ALUResult <= Result;
		
	END RTL;