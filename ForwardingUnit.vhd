LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY ForwardingUnit IS
    PORT(
        ID_EX_rs, ID_EX_rt, EX_MEM_rd, MEM_WB_rd : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
        EX_MEM_RegWrite, EX_MEM_MemRead, MEM_WB_RegWrite : IN STD_LOGIC;
        ForwardA, ForwardB : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
    );
END ForwardingUnit;

ARCHITECTURE RTL OF ForwardingUnit IS
    SIGNAL EX_MEM_rd_0, MEM_WB_rd_0 : STD_LOGIC;
    SIGNAL IDEXrs_EXMEMrd_EQ, IDEXrt_EXMEMrd_EQ : STD_LOGIC;
    SIGNAL IDEXrs_MEMWBrd_EQ, IDEXrt_MEMWBrd_EQ : STD_LOGIC;

    COMPONENT FiveBitComparator
        PORT(
            i_Ai, i_Bi : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
            o_GT, o_LT, o_EQ : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN
    -- Comparators
    Comparator1: FiveBitComparator
        PORT MAP(i_Ai => ID_EX_rs, i_Bi => EX_MEM_rd, o_GT => OPEN, o_LT => OPEN, o_EQ => IDEXrs_EXMEMrd_EQ);

    Comparator2: FiveBitComparator
        PORT MAP(i_Ai => ID_EX_rt, i_Bi => EX_MEM_rd, o_GT => OPEN, o_LT => OPEN, o_EQ => IDEXrt_EXMEMrd_EQ);

    Comparator3: FiveBitComparator
        PORT MAP(i_Ai => ID_EX_rs, i_Bi => MEM_WB_rd, o_GT => OPEN, o_LT => OPEN, o_EQ => IDEXrs_MEMWBrd_EQ);

    Comparator4: FiveBitComparator
        PORT MAP(i_Ai => ID_EX_rt, i_Bi => MEM_WB_rd, o_GT => OPEN, o_LT => OPEN, o_EQ => IDEXrt_MEMWBrd_EQ);

    Comparator5: FiveBitComparator
        PORT MAP(i_Ai => EX_MEM_rd, i_Bi => "00000", o_GT => OPEN, o_LT => OPEN, o_EQ => EX_MEM_rd_0);

    Comparator6: FiveBitComparator
        PORT MAP(i_Ai => MEM_WB_rd, i_Bi => "00000", o_GT => OPEN, o_LT => OPEN, o_EQ => MEM_WB_rd_0);

    -- ForwardA
    ForwardA(1) <= IDEXrs_EXMEMrd_EQ AND EX_MEM_RegWrite AND NOT EX_MEM_rd_0 AND NOT EX_MEM_MemRead;
    ForwardA(0) <= (NOT IDEXrs_EXMEMrd_EQ AND IDEXrs_MEMWBrd_EQ) AND MEM_WB_RegWrite AND NOT MEM_WB_rd_0;

    -- ForwardB
	 ForwardB(1) <= IDEXrt_EXMEMrd_EQ AND EX_MEM_RegWrite AND NOT EX_MEM_rd_0;
	 ForwardB(0) <= (NOT IDEXrt_EXMEMrd_EQ AND IDEXrt_MEMWBrd_EQ) AND MEM_WB_RegWrite AND NOT MEM_WB_rd_0;


END RTL;
