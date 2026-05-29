LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY SignExtend IS
    PORT(
        GReset, GClock, enable : IN STD_LOGIC;
		  Input : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
		  Output : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
		  
    );
END SignExtend;

ARCHITECTURE RTL OF SignExtend IS
	
	SIGNAL MSB : STD_LOGIC;
	
	BEGIN
		MSB <= Input(15);
		
		Output <= MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & MSB & Input;
	
END RTL;