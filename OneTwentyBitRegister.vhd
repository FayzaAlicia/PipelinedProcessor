LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY OneTwentyBitRegister IS
	PORT(
		i_resetBar, i_load : IN STD_LOGIC;
		i_clock : IN STD_LOGIC;
		i_Value : IN STD_LOGIC_VECTOR(119 downto 0);
		o_Value : OUT STD_LOGIC_VECTOR(119 downto 0));
END OneTwentyBitRegister;

ARCHITECTURE rtl OF OneTwentyBitRegister IS
	SIGNAL int_Value, int_notValue : STD_LOGIC_VECTOR(119 downto 0);
	
	COMPONENT enardFF_2
		PORT(
			i_resetBar : IN STD_LOGIC;
			i_d : IN STD_LOGIC;
			i_enable : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			o_q, o_qBar : OUT STD_LOGIC);
	END COMPONENT;
	
	BEGIN
	
	b119: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(119),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(119),
    o_qBar => int_notValue(119)
);
	b118: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(118),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(118),
    o_qBar => int_notValue(118)
);
	b117: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(117),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(117),
    o_qBar => int_notValue(117)
);
	b116: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(116),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(116),
    o_qBar => int_notValue(116)
);
	b115: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(115),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(115),
    o_qBar => int_notValue(115)
);
	b114: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(114),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(114),
    o_qBar => int_notValue(114)
);
	b113: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(113),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(113),
    o_qBar => int_notValue(113)
);
	b112: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(112),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(112),
    o_qBar => int_notValue(112)
);
	b111: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(111),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(111),
    o_qBar => int_notValue(111)
);
	b110: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(110),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(110),
    o_qBar => int_notValue(110)
);
	b109: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(109),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(109),
    o_qBar => int_notValue(109)
);
	b108: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(108),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(108),
    o_qBar => int_notValue(108)
);
	b107: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(107),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(107),
    o_qBar => int_notValue(107)
);
	b106: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(106),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(106),
    o_qBar => int_notValue(106)
);
	b105: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(105),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(105),
    o_qBar => int_notValue(105)
);
	b104: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(104),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(104),
    o_qBar => int_notValue(104)
);
	b103: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(103),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(103),
    o_qBar => int_notValue(103)
);
	b102: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(102),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(102),
    o_qBar => int_notValue(102)
);
	b101: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(101),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(101),
    o_qBar => int_notValue(101)
);
	b100: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(100),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(100),
    o_qBar => int_notValue(100)
);
	b99: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(99),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(99),
    o_qBar => int_notValue(99)
);
	b98: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(98),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(98),
    o_qBar => int_notValue(98)
);
	b97: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(97),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(97),
    o_qBar => int_notValue(97)
);
	b96: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(96),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(96),
    o_qBar => int_notValue(96)
);
	b95: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(95),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(95),
    o_qBar => int_notValue(95)
);
	b94: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(94),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(94),
    o_qBar => int_notValue(94)
);
	b93: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(93),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(93),
    o_qBar => int_notValue(93)
);
	b92: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(92),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(92),
    o_qBar => int_notValue(92)
);
	b91: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(91),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(91),
    o_qBar => int_notValue(91)
);
	b90: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(90),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(90),
    o_qBar => int_notValue(90)
);
	b89: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(89),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(89),
    o_qBar => int_notValue(89)
);
	b88: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(88),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(88),
    o_qBar => int_notValue(88)
);
	b87: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(87),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(87),
    o_qBar => int_notValue(87)
);
	b86: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(86),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(86),
    o_qBar => int_notValue(86)
);
	b85: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(85),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(85),
    o_qBar => int_notValue(85)
);
	b84: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(84),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(84),
    o_qBar => int_notValue(84)
);
	b83: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(83),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(83),
    o_qBar => int_notValue(83)
);
	b82: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(82),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(82),
    o_qBar => int_notValue(82)
);
	b81: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(81),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(81),
    o_qBar => int_notValue(81)
);
	b80: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(80),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(80),
    o_qBar => int_notValue(80)
);
	b79: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(79),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(79),
    o_qBar => int_notValue(79)
);
	b78: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(78),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(78),
    o_qBar => int_notValue(78)
);
	b77: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(77),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(77),
    o_qBar => int_notValue(77)
);
	b76: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(76),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(76),
    o_qBar => int_notValue(76)
);
	b75: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(75),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(75),
    o_qBar => int_notValue(75)
);
	b74: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(74),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(74),
    o_qBar => int_notValue(74)
);
	b73: enardFF_2
PORT MAP (
    i_resetBar => i_resetBar,
    i_d => i_Value(73),
    i_enable => i_load,
    i_clock => i_clock,
    o_q => int_Value(73),
    o_qBar => int_notValue(73)
);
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