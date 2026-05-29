LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY FullAdder IS
    PORT (
        i_CarryIn : in STD_LOGIC;           -- Carry input
        i_Ai, i_Bi : in STD_LOGIC;          -- Input bits A and B
        o_Sum : out STD_LOGIC;              -- Sum output
        o_CarryOut : out STD_LOGIC;           -- Carry output
		  enable : in STD_LOGIC
    );
END FullAdder;

ARCHITECTURE rtl of FullAdder is
    signal int_CarryOut1, int_CarryOut2, int_CarryOut3 : STD_LOGIC;

BEGIN
    -- Select the B value based on the Select signal

    -- Carry and Sum logic
    int_CarryOut1 <= (i_CarryIn xor i_Ai) and enable;  
    int_CarryOut2 <= int_CarryOut1 and i_Bi and enable;
    int_CarryOut3 <= i_CarryIn and i_Ai and enable;

    -- Output drivers
    o_CarryOut <= (int_CarryOut2 or int_CarryOut3) and enable;
    o_Sum <= (i_CarryIn xor i_Ai xor i_Bi) and enable;  -- Use selected B value
END rtl;
