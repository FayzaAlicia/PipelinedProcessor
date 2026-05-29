LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY SeventyThreeBitRegister IS
	PORT(
		i_resetBar, i_load : IN STD_LOGIC;
		i_clock : IN STD_LOGIC;
		i_Value : IN STD_LOGIC_VECTOR(72 downto 0);
		o_Value : OUT STD_LOGIC_VECTOR(72 downto 0));
END SeventyThreeBitRegister;

ARCHITECTURE rtl OF SeventyThreeBitRegister IS
	SIGNAL int_Value, int_notValue : STD_LOGIC_VECTOR(72 downto 0);
	
	COMPONENT enardFF_2
		PORT(
			i_resetBar : IN STD_LOGIC;
			i_d : IN STD_LOGIC;
			i_enable : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			o_q, o_qBar : OUT STD_LOGIC);
	END COMPONENT;
	
	BEGIN
	
	b72: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(72),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(72),
    o_qBar => int_notValue(72)
);

	b71: enardFF_2
PORT MAP (
	 i_resetBar => i_resetBar,
	 i_d => i_Value(71),
	 i_enable => i_load,
	 i_clock => i_clock,
	 o_q => int_Value(71),
	 o_qBar => int_notValue(71)
);
	
	b70: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(70),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(70),
    o_qBar => int_notValue(70)
);
	b69: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(69),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(69),
    o_qBar => int_notValue(69)
);
	b68: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(68),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(68),
    o_qBar => int_notValue(68)
);
	b67: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(67),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(67),
    o_qBar => int_notValue(67)
);
	b66: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(66),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(66),
    o_qBar => int_notValue(66)
);
	b65: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(65),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(65),
    o_qBar => int_notValue(65)
);
	b64: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(64),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(64),
    o_qBar => int_notValue(64)
);
	b63: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(63),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(63),
    o_qBar => int_notValue(63)
);
	b62: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(62),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(62),
    o_qBar => int_notValue(62)
);
	b61: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(61),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(61),
    o_qBar => int_notValue(61)
);
	b60: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(60),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(60),
    o_qBar => int_notValue(60)
);
	b59: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(59),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(59),
    o_qBar => int_notValue(59)
);
	b58: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(58),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(58),
    o_qBar => int_notValue(58)
);
	b57: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(57),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(57),
    o_qBar => int_notValue(57)
);
	b56: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(56),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(56),
    o_qBar => int_notValue(56)
);
	b55: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(55),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(55),
    o_qBar => int_notValue(55)
);
	b54: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(54),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(54),
    o_qBar => int_notValue(54)
);
	b53: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(53),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(53),
    o_qBar => int_notValue(53)
);
	b52: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(52),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(52),
    o_qBar => int_notValue(52)
);
	b51: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(51),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(51),
    o_qBar => int_notValue(51)
);
	b50: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(50),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(50),
    o_qBar => int_notValue(50)
);
	b49: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(49),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(49),
    o_qBar => int_notValue(49)
);
	b48: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(48),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(48),
    o_qBar => int_notValue(48)
);
	b47: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(47),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(47),
    o_qBar => int_notValue(47)
);
	b46: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(46),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(46),
    o_qBar => int_notValue(46)
);
	b45: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(45),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(45),
    o_qBar => int_notValue(45)
);
	b44: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(44),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(44),
    o_qBar => int_notValue(44)
);
	b43: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(43),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(43),
    o_qBar => int_notValue(43)
);
	b42: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(42),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(42),
    o_qBar => int_notValue(42)
);
	b41: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(41),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(41),
    o_qBar => int_notValue(41)
);
	b40: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(40),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(40),
    o_qBar => int_notValue(40)
);
	b39: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(39),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(39),
    o_qBar => int_notValue(39)
);
	b38: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(38),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(38),
    o_qBar => int_notValue(38)
);
	b37: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(37),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(37),
    o_qBar => int_notValue(37)
);
	b36: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(36),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(36),
    o_qBar => int_notValue(36)
);
	b35: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(35),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(35),
    o_qBar => int_notValue(35)
);
	b34: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(34),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(34),
    o_qBar => int_notValue(34)
);
	b33: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(33),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(33),
    o_qBar => int_notValue(33)
);
	b32: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(32),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(32),
    o_qBar => int_notValue(32)
);
	b31: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(31),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(31),
    o_qBar => int_notValue(31)
);
	b30: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(30),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(30),
    o_qBar => int_notValue(30)
);
	b29: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(29),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(29),
    o_qBar => int_notValue(29)
);
	b28: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(28),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(28),
    o_qBar => int_notValue(28)
);
	b27: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(27),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(27),
    o_qBar => int_notValue(27)
);
	b26: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(26),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(26),
    o_qBar => int_notValue(26)
);
	b25: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(25),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(25),
    o_qBar => int_notValue(25)
);
	b24: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(24),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(24),
    o_qBar => int_notValue(24)
);
	b23: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(23),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(23),
    o_qBar => int_notValue(23)
);
	b22: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(22),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(22),
    o_qBar => int_notValue(22)
);
	b21: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(21),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(21),
    o_qBar => int_notValue(21)
);
	b20: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(20),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(20),
    o_qBar => int_notValue(20)
);
	b19: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(19),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(19),
    o_qBar => int_notValue(19)
);
	b18: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(18),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(18),
    o_qBar => int_notValue(18)
);
	b17: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(17),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(17),
    o_qBar => int_notValue(17)
);
	b16: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(16),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(16),
    o_qBar => int_notValue(16)
);
	b15: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(15),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(15),
    o_qBar => int_notValue(15)
);
	b14: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(14),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(14),
    o_qBar => int_notValue(14)
);
	b13: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(13),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(13),
    o_qBar => int_notValue(13)
);
	b12: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(12),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(12),
    o_qBar => int_notValue(12)
);
	b11: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(11),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(11),
    o_qBar => int_notValue(11)
);
	b10: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(10),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(10),
    o_qBar => int_notValue(10)
);
	b9: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(9),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(9),
    o_qBar => int_notValue(9)
);
	b8: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(8),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(8),
    o_qBar => int_notValue(8)
);
	b7: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(7),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(7),
    o_qBar => int_notValue(7)
);
	b6: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(6),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(6),
    o_qBar => int_notValue(6)
);
	b5: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(5),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(5),
    o_qBar => int_notValue(5)
);
	b4: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(4),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(4),
    o_qBar => int_notValue(4)
);
	b3: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(3),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(3),
    o_qBar => int_notValue(3)
);
	b2: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(2),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(2),
    o_qBar => int_notValue(2)
);
	b1: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(1),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(1),
    o_qBar => int_notValue(1)
);
	b0: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(0),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(0),
    o_qBar => int_notValue(0)
);
	
	-- Output Driver
	o_Value <= int_Value;
END rtl;