LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY HazardDetectionUnit IS
	PORT(
		ID_EX_rt, IF_ID_rs, IF_ID_rt : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		ID_EX_MemRead : IN STD_LOGIC;
		MUXSel, PCWrite, IF_ID_Write : OUT STD_LOGIC
	);
END HazardDetectionUnit;

ARCHITECTURE RTL OF HazardDetectionUnit IS
	SIGNAL IDEXrt_IFIDrs_EQ, IDEXrt_IFIDrt_EQ, IF_ID_rs_0, IF_ID_rt_0 : STD_LOGIC;
	
	COMPONENT FiveBitComparator
        PORT(
            i_Ai, i_Bi : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
            o_GT, o_LT, o_EQ : OUT STD_LOGIC
        );
    END COMPONENT;
	
	BEGIN
	
	Comparator1: FiveBitComparator
	PORT MAP(
		i_Ai => ID_EX_rt,
		i_Bi => IF_ID_rs,
		o_GT=> OPEN,
		o_LT => OPEN,
		o_EQ => IDEXrt_IFIDrs_EQ
	);
	
	Comparator2: FiveBitComparator
	PORT MAP(
		i_Ai => ID_EX_rt,
		i_Bi => IF_ID_rt,
		o_GT=> OPEN,
		o_LT => OPEN,
		o_EQ => IDEXrt_IFIDrt_EQ
	);
	
	Comparator3: FiveBitComparator
	PORT MAP(
		i_Ai => IF_ID_rs,
		i_Bi => "00000",
		o_GT=> OPEN,
		o_LT => OPEN,
		o_EQ => IF_ID_rs_0
	);
	
	Comparator4: FiveBitComparator
	PORT MAP(
		i_Ai => IF_ID_rt,
		i_Bi => "00000",
		o_GT=> OPEN,
		o_LT => OPEN,
		o_EQ => IF_ID_rt_0
	);
	
	PCWrite <= NOT (((IDEXrt_IFIDrt_EQ AND NOT IF_ID_rt_0) OR (IDEXrt_IFIDrs_EQ AND NOT IF_ID_rs_0)) AND ID_EX_MemRead);
	IF_ID_Write <= NOT (((IDEXrt_IFIDrt_EQ AND NOT IF_ID_rt_0) OR (IDEXrt_IFIDrs_EQ AND NOT IF_ID_rs_0)) AND ID_EX_MemRead);
	MuxSel <= ((IDEXrt_IFIDrt_EQ AND NOT IF_ID_rt_0) OR (IDEXrt_IFIDrs_EQ AND NOT IF_ID_rs_0)) AND ID_EX_MemRead;
	
END RTL;
	