LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY ALUControl IS
    PORT(
        GReset, GClock, enable : IN STD_LOGIC;
		  ALUOp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		  FunctionField : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		  ALUControl : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END ALUControl;

ARCHITECTURE RTL OF ALUControl IS

	SIGNAL A, B, C, D, E, F, G, H, W, X, Y, Z : STD_LOGIC;
	
	BEGIN
		A <= ALUOp(1);
		B <= ALUOp(0);
		C <= FunctionField(5);
		D <= FunctionField(4);
		E <= FunctionField(3);
		F <= FunctionField(2);
		G <= FunctionField(1);
		H <= FunctionField(0);
		
		W <= '0';
		X <= (NOT A AND B) OR (A AND B) OR (A AND NOT B AND C AND NOT D AND NOT E AND NOT F AND G AND NOT H) OR (A AND NOT B AND C AND NOT D AND E AND NOT F AND G AND NOT H);
		Y <= (NOT A AND NOT B) OR (NOT A AND B) OR (A AND B) OR (A AND NOT B AND C AND NOT D AND NOT E AND NOT F AND NOT G AND NOT H) OR (A AND NOT B AND C AND NOT D AND NOT E AND NOT F AND G AND NOT H) OR (A AND NOT B AND C AND NOT D AND E AND NOT F AND G AND NOT H);
		Z <= (A AND NOT B AND C AND NOT D AND NOT E AND F AND NOT G AND H) OR (A AND NOT B AND C AND NOT D AND E AND NOT F AND G AND NOT H);
		
		ALUControl <= W & X & Y & Z;
		
END RTL;