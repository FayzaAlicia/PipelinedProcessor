-- JumpDetector.vhd
-- Fully structural implementation of opcode = "000010" (JUMP)

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY JumpDetector IS
    PORT (
        opcode : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        isJump : OUT STD_LOGIC
    );
END JumpDetector;

ARCHITECTURE Structural OF JumpDetector IS
    SIGNAL not0, not1, not2, not3, eq4, not5 : STD_LOGIC;
    SIGNAL and0, and1, and2, and3, and4, and5 : STD_LOGIC;
BEGIN
    -- opcode = "000010"
    -- means: NOT(opcode(5)), NOT(opcode(4)), NOT(opcode(3)), NOT(opcode(2)), opcode(1), NOT(opcode(0))

    not0 <= NOT opcode(5);
    not1 <= NOT opcode(4);
    not2 <= NOT opcode(3);
    not3 <= NOT opcode(2);
    eq4  <= opcode(1);
    not5 <= NOT opcode(0);

    and0 <= not0 AND not1;
    and1 <= and0 AND not2;
    and2 <= and1 AND not3;
    and3 <= and2 AND eq4;
    and4 <= and3 AND not5;

    isJump <= and4;
END Structural;
