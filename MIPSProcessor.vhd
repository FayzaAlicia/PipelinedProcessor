LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY MIPSProcessor IS --------CHANGE PLL INPUT FREQUENCY FROM 5MHZ TO 2 HZ AND CLOCK DELAY FROM GCLOCK TO SLOWEDCLOCK FOR BOARD DEMONSTRATION
    PORT(
        GReset, GClock, enable : IN STD_LOGIC;
		  ValueSelect, InstrSelect : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		  BranchOut, BranchNEOut, ZeroOut, MemWriteOut, RegWriteOut, locked : OUT STD_LOGIC;
		  MuxOut, InstructionOut : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
--		  mxo1, mxo2, mxo3, mxo4, mxo6, mxo7, mxo8, pcc, alur3, alur2, alur1, ALUR, rd1, rd2, rd, IFfInstruction, DataMEM, idexRD2 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
--		  mxo5, IFIDrs, IFIDrt, dstReg, idex_rs, idex_rt, ExMem_rd, MemWb_rd : OUT STD_LOGIC_VECTOR(4 DOWNTO 0)	;
--		  ADDR : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)	;
--		  regsEQ, pcw, IDEXMR, dataWrite, MTR, c0, c1, c2, c3, c4, c5, c6, jumpp, ExMem_RegWrite, MemWb_RegWrite, dataMemread : OUT STD_LOGIC;
--		  FORA, FORB : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)	
		  IB0a, IB0b, IB0c, IB0d, IB0e, IB0f, IB0g, IB1a, IB1b, IB1c, IB1d, IB1e, IB1f, IB1g, IB2a, IB2b, IB2c, IB2d, IB2e, IB2f, IB2g, IB3a, IB3b, IB3c, IB3d, IB3e, IB3f, IB3g, IB4a, IB4b, IB4c, IB4d, IB4e, IB4f, IB4g, IB5a, IB5b, IB5c, IB5d, IB5e, IB5f, IB5g, IB6a, IB6b, IB6c, IB6d, IB6e, IB6f, IB6g, IB7a, IB7b, IB7c, IB7d, IB7e, IB7f, IB7g : OUT STD_LOGIC
    );
END MIPSProcessor;

ARCHITECTURE RTL OF MIPSProcessor IS

	SIGNAL regDst, Jump, Branch, BranchNE, MemtoReg, MemWrite, ALUSrc, RegWrite, Zero, IF_ID_Write, IF_Flush, MUX2Sel, PCWrite, Reg1_2EQ, SlowedClock, clk0, clk1, clk2, clk3, clk00, clk11, clk22, clk33, regDstOut, JumpOut, MemReadOut, MemtoRegOut, AluOp1Out, AluOp0Out, AluSrcOut : STD_LOGIC; --, Clock2 : STD_LOGIC;
	SIGNAL MemRead : STD_LOGIC := '1';
	SIGNAL ReadData1Out, ReadData2Out, ReadDataOut, MUXOut1, MUXOut2, MUXOut3, MUXOut4, MUXOut6, MUXOut7, MUXOut8, ALUResult1, ALUResult2, ALUResult3, Instruction, SignExtendOut, SHL2Out1, SHL2Out2, SHL2Out2_Incomplete, IFInstruction, IDInstruction, EXInstruction, MEMInstruction, WBInstruction, InstructionOutput : STD_LOGIC_VECTOR(31 DOWNTO 0);
	SIGNAL PCOut : STD_LOGIC_VECTOR(31 DOWNTO 0) := "00000000000000000000000000000000"; --, PCOutPrev : STD_LOGIC_VECTOR(31 DOWNTO 0) := "00000000000000000000000000000000";
	SIGNAL MUXOut5 : STD_LOGIC_VECTOR (4 DOWNTO 0);
	SIGNAL ALUOp : STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL ALUControlOut, IB0, IB1, IB2, IB3, IB4, IB5, IB6, IB7 : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL IF_ID_OUT : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL ID_EX_OUT : STD_LOGIC_VECTOR(119 DOWNTO 0);
	SIGNAL EX_MEM_OUT : STD_LOGIC_VECTOR(72 DOWNTO 0);
	SIGNAL MEM_WB_OUT : STD_LOGIC_VECTOR(70 DOWNTO 0);
	SIGNAL ForwardA, ForwardB : STD_LOGIC_VECTOR(1 DOWNTO 0);
	
	COMPONENT InstructionMemory
   PORT (
		address    : in  std_logic_vector(7 downto 0);
      clock      : in  std_logic;
      q          : out std_logic_vector(31 downto 0)
   );
	END COMPONENT;

	COMPONENT DataMemory
		PORT (
			address    : in  std_logic_vector(7 downto 0);
			clock	     : IN STD_LOGIC  := '1';
			data       : in  std_logic_vector(31 downto 0);
			wren       : in  std_logic;
			rden		  : IN STD_LOGIC  := '1';
			q          : out std_logic_vector(31 downto 0)
      );
	END COMPONENT;
	
	COMPONENT ALUControl
		PORT (
        GReset, GClock, enable : IN STD_LOGIC;
		  ALUOp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		  FunctionField : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		  ALUControl : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
      );
	END COMPONENT;
	
	COMPONENT ControlLogic
		PORT (
        GReset, GClock, enable : IN STD_LOGIC;
		  OPCode : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		  RegDst, Jump, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch, BranchNE : OUT STD_LOGIC;
		  ALUOp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
      );
	END COMPONENT;
	
	COMPONENT Registers
		PORT (
        ReadReg1, ReadReg2, WriteReg : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
        WriteData : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        RegWrite : IN STD_LOGIC;
        i_clock, i_resetBar : IN STD_LOGIC;
        ReadData1, ReadData2 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
      );
	END COMPONENT;
	
	COMPONENT ThirtyTwoBitALU
		PORT (
        GReset, GClock, enable : IN STD_LOGIC;
		  ALUControl : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		  A, B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		  ALUResult : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
		  Zero : OUT STD_LOGIC
      );
	END COMPONENT;
	
	COMPONENT SignExtend
		PORT (
        GReset, GClock, enable : IN STD_LOGIC;
		  Input : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
		  Output : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
      );
	END COMPONENT;
	
	COMPONENT LeftShiftReg32Bits
		PORT (
        input_val  : in  std_logic_vector(31 downto 0);
        shift_amt  : in  std_logic_vector(2 downto 0);
        output_val : out std_logic_vector(31 downto 0)
      );
	END COMPONENT;
	
	COMPONENT Two_One_MUX_32Bits
		PORT (
        a, b : in std_logic_vector(31 downto 0);
        sel  : in std_logic;
        y    : out std_logic_vector(31 downto 0)
      );
	END COMPONENT;
	
	COMPONENT Two_One_MUX_5Bits
		PORT (
        a, b : in std_logic_vector(4 downto 0);
        sel  : in std_logic;
        y    : out std_logic_vector(4 downto 0)
      );
	END COMPONENT;
	
	COMPONENT ThirtyTwoBitRegister
		PORT (
         i_resetBar, i_load : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			i_Value : IN STD_LOGIC_VECTOR(31 downto 0);
			o_Value : OUT STD_LOGIC_VECTOR(31 downto 0)
      );
	END COMPONENT;
	
	COMPONENT ThirtyTwoBitAdder
		PORT(
			A, B : IN STD_LOGIC_VECTOR(31 downto 0);
			CarryOut : OUT STD_LOGIC;
			AddORSub : IN STD_LOGIC;
			SumORDiff : OUT STD_LOGIC_VECTOR(31 downto 0);
			enable : IN STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT six_to_one_mux
        PORT (
            a, b, c, d, e, f : IN std_logic;
            sel : IN std_logic_vector(2 downto 0);
            y : OUT std_logic
        );
    END COMPONENT;
	
	COMPONENT Six_One_MUX_32Bits
		PORT (
        in0, in1, in2, in3, in4, in5 : in std_logic_vector(31 downto 0);
        sel : in std_logic_vector(2 downto 0);
        y : out std_logic_vector(31 downto 0)
      );
	END COMPONENT;
	
	COMPONENT dec_7seg 
		PORT(
			i_hexDigit	: IN STD_LOGIC_VECTOR(3 downto 0);
			o_segment_a, o_segment_b, o_segment_c, o_segment_d, o_segment_e, 
			o_segment_f, o_segment_g : OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT OneTwentyBitRegister
		PORT(
			i_resetBar, i_load : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			i_Value : IN STD_LOGIC_VECTOR(119 downto 0);
			o_Value : OUT STD_LOGIC_VECTOR(119 downto 0)
		);
	END COMPONENT;
	
	COMPONENT SeventyOneBitRegister
		PORT(
			i_resetBar, i_load : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			i_Value : IN STD_LOGIC_VECTOR(70 downto 0);
			o_Value : OUT STD_LOGIC_VECTOR(70 downto 0)
		);
	END COMPONENT;
	
	COMPONENT SixtyFourBitRegister
		PORT(
			i_resetBar, i_load : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			i_Value : IN STD_LOGIC_VECTOR(63 downto 0);
			o_Value : OUT STD_LOGIC_VECTOR(63 downto 0)
		);
	END COMPONENT;
	
	COMPONENT SeventyThreeBitRegister
		PORT(
			i_resetBar, i_load : IN STD_LOGIC;
			i_clock : IN STD_LOGIC;
			i_Value : IN STD_LOGIC_VECTOR(72 downto 0);
			o_Value : OUT STD_LOGIC_VECTOR(72 downto 0)
		);
	END COMPONENT;

	COMPONENT HazardDetectionUnit
		PORT(
			ID_EX_rt, IF_ID_rs, IF_ID_rt : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			ID_EX_MemRead : IN STD_LOGIC;
			MUXSel, PCWrite, IF_ID_Write : OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT ForwardingUnit
		PORT(
			ID_EX_rs, ID_EX_rt,EX_MEM_rd, MEM_WB_rd : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			EX_MEM_RegWrite, EX_MEM_MemRead, MEM_WB_RegWrite : IN STD_LOGIC;
			ForwardA, ForwardB : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
		);
	END COMPONENT;
	
	COMPONENT ThirtyTwoBitComparator
		PORT(
			i_Ai, i_Bi : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
			o_GT, o_LT, o_EQ : OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT Three_One_MUX_32Bits
    PORT(
        a, b, c : in std_logic_vector(31 downto 0);
        sel     : in std_logic_vector(1 downto 0);
        y       : out std_logic_vector(31 downto 0)
    );
	END COMPONENT;
	
	COMPONENT ClockDelay 
		PORT(
			areset		: IN STD_LOGIC  := '0';
			inclk0		: IN STD_LOGIC  := '0';
			c0		: OUT STD_LOGIC ;
			c1		: OUT STD_LOGIC ;
			c2		: OUT STD_LOGIC ;
			c3		: OUT STD_LOGIC ;
			c4		: OUT STD_LOGIC ;
			locked		: OUT STD_LOGIC 
		);
	END COMPONENT;
	
	COMPONENT clk_div
		PORT(
			clock_25Mhz				: IN	STD_LOGIC;
			clock_1MHz				: OUT	STD_LOGIC;
			clock_100KHz			: OUT	STD_LOGIC;
			clock_10KHz				: OUT	STD_LOGIC;
			clock_1KHz				: OUT	STD_LOGIC;
			clock_100Hz				: OUT	STD_LOGIC;
			clock_10Hz				: OUT	STD_LOGIC;
			clock_1Hz				: OUT	STD_LOGIC);
	END COMPONENT;

	BEGIN
	
	ALUControlModule: ALUControl
		PORT MAP(
			GReset => GReset,
			GClock => GClock ,
			enable => enable,
		   ALUOp => ID_EX_OUT(114 DOWNTO 113),
		   FunctionField => ID_EX_OUT(20 DOWNTO 15),
		   ALUControl => ALUControlOut
	   );
		
	ControlModule: ControlLogic
		PORT MAP(
			GReset => GReset,
			GClock => GClock,
			enable => enable,
		   OPCode => IF_ID_OUT(31 DOWNTO 26),
		   RegDst => RegDst,
			Jump => Jump,
			ALUSrc => ALUSrc,
			MemtoReg => MemtoReg,
			RegWrite => RegWrite,
			MemRead => MemRead,
			MemWrite => MemWrite,
			Branch => Branch,
			BranchNE => BranchNE,
		   ALUOp => ALUOp
	   );
		
		ALU1: ThirtyTwoBitALU
		PORT MAP(
			GReset => GReset,
			GClock => GClock,
			enable => enable,
		   ALUControl => ALUControlOut,
		   A => MUXOut3,
			B => MUXOut7,
		   ALUResult => ALUResult1,
		   Zero => Open
	   );
		
		ALU2: ThirtyTwoBitAdder
	   PORT MAP(
			A => SHL2Out1,
			B => IF_ID_OUT(63 DOWNTO 32),
			AddORSub => '0', --ADDITION
			enable => enable,
			SumORDiff => ALUResult2,
			CarryOut => open
	   );
		
		ALU3: ThirtyTwoBitAdder
		PORT MAP(
		   A => PCOut,
			B => "00000000000000000000000000000100", -- PLUS 4
			AddORSub => '0', --ADDITION
			enable => enable,
		   SumORDiff => ALUResult3,
		   CarryOut => OPEN
	   );
		
		SignExtention: SignExtend
		PORT MAP(
			GReset => GReset,
			GClock => GClock,
			enable => enable,
		   Input => IF_ID_OUT(15 DOWNTO 0),
		   Output => SignExtendOut
	   );
		
		MUX1: Two_One_MUX_32Bits
		PORT MAP(
			a => ALUResult3,
			b => ALUResult2,
         sel => Branch AND Reg1_2EQ,
         y =>  MUXOut1
	   );
		
		MUX2: Two_One_MUX_32Bits
		PORT MAP(
			a => RegWrite & MemtoReg & MemWrite & MemRead & RegDst & ALUOp & ALUSrc & "000000000000000000000000",
			b => "00000000000000000000000000000000",
         sel => MUX2Sel,
         y =>  MUXOut2
	   );
		
		MUX3: Three_One_MUX_32Bits
		PORT MAP(
			a => ID_EX_OUT(111 DOWNTO 80),
			b => MUXOut6,
			c => EX_MEM_OUT(68 DOWNTO 37),
         sel => ForwardA,
         y =>  MUXOut3
	   );
		
		MUX4: Three_One_MUX_32Bits
		PORT MAP(
			a => ID_EX_OUT(78 DOWNTO 47),
			b => MUXOut6,
			c => EX_MEM_OUT(68 DOWNTO 37),
         sel => ForwardB,
         y =>  MUXOut4
	   );
		
		MUX5: Two_One_MUX_5Bits
		PORT MAP(
			a => ID_EX_OUT(9 DOWNTO 5),
			b => ID_EX_OUT(4 DOWNTO 0),
         sel => ID_EX_OUT(115),
         y =>  MUXOut5
	   );
		
		MUX6: Two_One_MUX_32Bits
		PORT MAP(
			a => MEM_WB_OUT(36 DOWNTO 5),
			b => MEM_WB_OUT(68 DOWNTO 37),
         sel => MEM_WB_OUT(69),
         y =>  MUXOut6
	   );
		
		MUX7: Two_One_MUX_32Bits
		PORT MAP(
			a => MUXOut4,
			b => ID_EX_OUT(46 DOWNTO 15),
         sel => ID_EX_OUT(112),
         y =>  MUXOut7
	   );
		
		MUX8: Two_One_MUX_32Bits
		PORT MAP(
			a => MUXOut1,
			b => SHL2Out2,
         sel => Jump,
         y =>  MUXOut8
	   );
		
		ShiftLeft1: LeftShiftReg32Bits
		PORT MAP(
			input_val => SignExtendOut,
         shift_amt => "010", -- SHIFT BY 2
         output_val => SHL2Out1
	   );
		
		ShiftLeft2: LeftShiftReg32Bits
		PORT MAP(
			input_val => "000000" & IF_ID_OUT(25 DOWNTO 0),
         shift_amt => "010", -- SHIFT BY 2
         output_val => SHL2Out2_Incomplete
	   );
		SHL2Out2 <= IF_ID_OUT(63 DOWNTO 60) & SHL2Out2_Incomplete(27 DOWNTO 0); --TO ADD PC + 4
		
		PC: ThirtyTwoBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => PCWrite,
			i_clock => clk3,
			i_Value => MUXOut8,
			o_Value => PCOut
		);
		
		RegisterModule: Registers
		PORT MAP(
			ReadReg1 => IF_ID_OUT(25 DOWNTO 21),
			ReadReg2 => IF_ID_OUT(20 DOWNTO 16),
			WriteReg => MEM_WB_OUT(4 DOWNTO 0),
         WriteData => MUXOut6,
         RegWrite => MEM_WB_OUT(70),
         i_clock => clk2,
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
         ReadData1 => ReadData1Out,
			ReadData2 => ReadData2Out
	   );
		
		InstructionModule: InstructionMemory
		PORT MAP(
			address => PCOut(9 DOWNTO 2),
			clock	=> clk0,
			q => Instruction
	   );
		
		DataMemoryModule: DataMemory
		PORT MAP (
			address => EX_MEM_OUT(44 DOWNTO 37),
			clock	=> clk2,
			data => EX_MEM_OUT(36 DOWNTO 5),
			wren => EX_MEM_OUT(70),
			rden => EX_MEM_OUT(69),
			q => ReadDataOut  
		);

		IF_ID: SixtyFourBitRegister
		PORT MAP(
			i_resetBar => NOT IF_Flush OR NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => IF_ID_Write,
			i_clock => clk1,
			i_Value => ALUResult3 & Instruction,
			o_Value => IF_ID_OUT
		);
		
		ID_EX: OneTwentyBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => MUXOut2(31 DOWNTO 24) & ReadData1Out & Reg1_2EQ & ReadData2Out & SignExtendOut & IF_ID_OUT(25 DOWNTO 21) & IF_ID_OUT(20 DOWNTO 16) & IF_ID_OUT(15 DOWNTO 11),
			o_Value => ID_EX_OUT
		);
		
		EX_MEM: SeventyThreeBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => ID_EX_OUT(119) & ID_EX_OUT(118) & ID_EX_OUT(117) & ID_EX_OUT(116) & ALUResult1 & MUXOut4 & MUXOut5,
			o_Value => EX_MEM_OUT
		);
		
		MEM_WB: SeventyOneBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => EX_MEM_OUT(72) & EX_MEM_OUT(71) & ReadDataOut & EX_MEM_OUT(68 DOWNTO 37) & EX_MEM_OUT(4 DOWNTO 0),
			o_Value => MEM_WB_OUT
		);
		
		Hazard: HazardDetectionUnit
		PORT MAP(
			ID_EX_rt => ID_EX_OUT(9 DOWNTO 5), 
			IF_ID_rs => IF_ID_OUT(20 DOWNTO 16), 
			IF_ID_rt => IF_ID_OUT(25 DOWNTO 21),
			ID_EX_MemRead => ID_EX_OUT(116),
			MUXSel => MUX2Sel, 
			PCWrite => PCWrite, 
			IF_ID_Write => IF_ID_Write
		);
		
		Forward: ForwardingUnit
		PORT MAP(
			ID_EX_rs => ID_EX_OUT(14 DOWNTO 10), 
			ID_EX_rt => ID_EX_OUT(9 DOWNTO 5),
			EX_MEM_rd => EX_MEM_OUT(4 DOWNTO 0), 
			MEM_WB_rd => MEM_WB_OUT(4 DOWNTO 0),
			EX_MEM_RegWrite => EX_MEM_OUT(72), 
			EX_MEM_MemRead => EX_MEM_OUT(69),
			MEM_WB_RegWrite => MEM_WB_OUT(70),
			ForwardA => ForwardA, 
			ForwardB => ForwardB
		);

		comparator: ThirtyTwoBitComparator
		PORT MAP(
			i_Ai => ReadData1Out,
			i_Bi => ReadData2Out,
			o_GT => OPEN,
			o_LT => OPEN,
			o_EQ => Reg1_2EQ
	   );
		
		IFInstr: ThirtyTwoBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => Instruction,
			o_Value => IFInstruction
		);
		
		IDInstr: ThirtyTwoBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => IFInstruction,
			o_Value => IDInstruction
		);
		
		
		EXInstr: ThirtyTwoBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => IDInstruction,
			o_Value => EXInstruction
		);
		
		
		MEMInstr: ThirtyTwoBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => EXInstruction,
			o_Value => MEMInstruction
		);
		
		
		WBInstr: ThirtyTwoBitRegister
		PORT MAP(
			i_resetBar => NOT GReset, --ACCOUNT FOR RESETBAR
			i_load => '1',
			i_clock => clk1,
			i_Value => MEMInstruction,
			o_Value => WBInstruction
		);
			
		ClkGen: ClockDelay
		PORT MAP(
			areset => GReset,
			inclk0 => GClock, --SlowedClock, --GClock,
			c0 => clk0,
			c1 => clk1,
			c2 => clk2,
			c3 => clk3,
			c4 => OPEN,
			locked => locked
		);
		
--		Clk0Gen: clk_div
--		PORT MAP(
--			clock_25Mhz => clk00,
--			clock_1MHz => OPEN,
--			clock_100KHz => OPEN,
--			clock_10KHz => OPEN,
--			clock_1KHz => OPEN,
--			clock_100Hz	=> OPEN,
--			clock_10Hz => OPEN,
--			clock_1Hz => clk0
--		);
--		
--		Clk1Gen: clk_div
--		PORT MAP(
--			clock_25Mhz => clk11,
--			clock_1MHz => OPEN,
--			clock_100KHz => OPEN,
--			clock_10KHz => OPEN,
--			clock_1KHz => OPEN,
--			clock_100Hz	=> OPEN,
--			clock_10Hz => OPEN,
--			clock_1Hz => clk1
--		);
--		
--		Clk2Gen: clk_div
--		PORT MAP(
--			clock_25Mhz => clk22,
--			clock_1MHz => OPEN,
--			clock_100KHz => OPEN,
--			clock_10KHz => OPEN,
--			clock_1KHz => OPEN,
--			clock_100Hz	=> OPEN,
--			clock_10Hz => OPEN,
--			clock_1Hz => clk2
--		);
--		
--		Clk3Gen: clk_div
--		PORT MAP(
--			clock_25Mhz => clk33,
--			clock_1MHz => OPEN,
--			clock_100KHz => OPEN,
--			clock_10KHz => OPEN,
--			clock_1KHz => OPEN,
--			clock_100Hz	=> OPEN,
--			clock_10Hz => OPEN,
--			clock_1Hz => clk3
--		);
		
		OutputMux1: Six_One_MUX_32Bits
		PORT MAP(
			in0 => PCOut,
			in1 => ALUResult1,
			in2 => MUXOut3, 
			in3 => MUXOut4,
			in4 => MUXOut6,
			in5 => "000000000000000000000000" & "0" & RegDstOut & JumpOut & MemReadOut & MemtoRegOut & ALUOp1Out & ALUOp0Out & ALUSrcOut,
         sel => ValueSelect,
         y => MuxOut
	   );
		
		OutputMux2: Six_One_MUX_32Bits
		PORT MAP(
			in0 => IFInstruction,
			in1 => IDInstruction,
			in2 => EXInstruction, 
			in3 => MEMInstruction,
			in4 => WBInstruction,
			in5 => "00000000000000000000000000000000",
         sel => InstrSelect,
         y => InstructionOutput
	   );
		
		branchMux:  six_to_one_mux 
		PORT MAP(
			a => Branch,  
			b => '0',  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => BranchOut
		);
		
		zeroMux:  six_to_one_mux 
		PORT MAP(
			a => Reg1_2EQ,  
			b => '0',  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0', 
			sel => InstrSelect, 
			y => ZeroOut
		);
		
		memWriteMux:  six_to_one_mux 
		PORT MAP(
			a => MemWrite,  
			b => ID_EX_OUT(117),  
			c => EX_MEM_OUT(70),  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => MemWriteOut
		);
		
		regWriteMux:  six_to_one_mux 
		PORT MAP(
			a => RegWrite,  
			b => ID_EX_OUT(119),  
			c => EX_MEM_OUT(72), 
			d => MEM_WB_OUT(70),  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => RegWriteOut
		);
		
		regDstMux:  six_to_one_mux 
		PORT MAP(
			a => regDst,  
			b => ID_EX_OUT(115),  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => regDstOut
		);
		
		jumpMux:  six_to_one_mux 
		PORT MAP(
			a => Jump,  
			b => '0',  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => JumpOut
		);
		
		memReadMux:  six_to_one_mux 
		PORT MAP(
			a => MemRead,  
			b => ID_EX_OUT(116),  
			c => EX_MEM_OUT(69),  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => MemReadOut
		);
		
		memtoRegMux:  six_to_one_mux 
		PORT MAP(
			a => MemtoReg,  
			b => ID_EX_OUT(118),  
			c => EX_MEM_OUT(71), 
			d => MEM_WB_OUT(69),  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => MemtoRegOut
		);
		
		aluOp1Mux:  six_to_one_mux 
		PORT MAP(
			a => ALUOp(1),  
			b => ID_EX_OUT(114),  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => AluOp1Out
		);
		
		aluOp0Mux:  six_to_one_mux 
		PORT MAP(
			a => ALUOp(0),  
			b => ID_EX_OUT(113),  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => AluOp0Out
		);
		
		aluSrcMux:  six_to_one_mux 
		PORT MAP(
			a => AluSrc,  
			b => ID_EX_OUT(112),  
			c => '0',  
			d => '0',  
			e => '0',  
			f => '0',  
			sel => InstrSelect, 
			y => AluSrcOut
		);
		
		InstructionB0: dec_7seg
		PORT MAP(
			i_hexDigit => IB0,
			o_segment_a => IB0a, 
			o_segment_b => IB0b, 
			o_segment_c => IB0c, 
			o_segment_d => IB0d, 
			o_segment_e => IB0e, 
			o_segment_f => IB0f, 
			o_segment_g => IB0g
	   );
		
		InstructionB1: dec_7seg
		PORT MAP(
			i_hexDigit => IB1,
			o_segment_a => IB1a, 
			o_segment_b => IB1b, 
			o_segment_c => IB1c, 
			o_segment_d => IB1d, 
			o_segment_e => IB1e, 
			o_segment_f => IB1f, 
			o_segment_g => IB1g
	   );
		
		InstructionB2: dec_7seg
		PORT MAP(
			i_hexDigit => IB2,
			o_segment_a => IB2a, 
			o_segment_b => IB2b, 
			o_segment_c => IB2c, 
			o_segment_d => IB2d, 
			o_segment_e => IB2e, 
			o_segment_f => IB2f, 
			o_segment_g => IB2g
	   );
		
		InstructionB3: dec_7seg
		PORT MAP(
			i_hexDigit => IB3,
			o_segment_a => IB3a, 
			o_segment_b => IB3b, 
			o_segment_c => IB3c, 
			o_segment_d => IB3d, 
			o_segment_e => IB3e, 
			o_segment_f => IB3f, 
			o_segment_g => IB3g
	   );
		
		InstructionB4: dec_7seg
		PORT MAP(
			i_hexDigit => IB4,
			o_segment_a => IB4a, 
			o_segment_b => IB4b, 
			o_segment_c => IB4c, 
			o_segment_d => IB4d, 
			o_segment_e => IB4e, 
			o_segment_f => IB4f, 
			o_segment_g => IB4g
	   );
		
		InstructionB5: dec_7seg
		PORT MAP(
			i_hexDigit => IB5,
			o_segment_a => IB5a, 
			o_segment_b => IB5b, 
			o_segment_c => IB5c, 
			o_segment_d => IB5d, 
			o_segment_e => IB5e, 
			o_segment_f => IB5f, 
			o_segment_g => IB5g
	   );
		
		InstructionB6: dec_7seg
		PORT MAP(
			i_hexDigit => IB6,
			o_segment_a => IB6a, 
			o_segment_b => IB6b, 
			o_segment_c => IB6c, 
			o_segment_d => IB6d, 
			o_segment_e => IB6e, 
			o_segment_f => IB6f, 
			o_segment_g => IB6g
	   );
		
		InstructionB7: dec_7seg
		PORT MAP(
			i_hexDigit => IB7,
			o_segment_a => IB7a, 
			o_segment_b => IB7b, 
			o_segment_c => IB7c, 
			o_segment_d => IB7d, 
			o_segment_e => IB7e, 
			o_segment_f => IB7f, 
			o_segment_g => IB7g
	   );
			
--		--OUTPUT DRIVERS
		IF_Flush <= Jump OR (Branch AND Reg1_2EQ);
		InstructionOut <= InstructionOutput;
		IB7 <= InstructionOutput(31 DOWNTO 28);
		IB6 <= InstructionOutput(27 DOWNTO 24);
		IB5 <= InstructionOutput(23 DOWNTO 20);
		IB4 <= InstructionOutput(19 DOWNTO 16);
		IB3 <= InstructionOutput(15 DOWNTO 12);
		IB2 <= InstructionOutput(11 DOWNTO 8);
		IB1 <= InstructionOutput(7 DOWNTO 4);
		IB0 <= InstructionOutput(3 DOWNTO 0);
		
		
--		mxo8 <= MUXOut8;
--		mxo7 <= MUXOut7;
--		mxo6 <= MUXOut6;
--		mxo5 <= MUXOut5;
--		mxo4 <= MUXOut4;
--		mxo3 <= MUXOut3;
--		mxo2 <= MUXOut2;
--		mxo1 <= MUXOut1;
--		pcc <= pcout;
--		regsEQ <= reg1_2EQ;
--		alur3 <= ALUResult3;
--		alur2 <= ALUResult2;
--		alur1 <= ALUResult1;
--		pcw <= pcwrite;
--		IDEXMR <= ID_EX_OUT(114);
--		IFIDrs <= IF_ID_OUT(20 DOWNTO 16);
--		IFIDrt <= IF_ID_OUT(25 DOWNTO 21);
--		IFfInstruction <= IF_ID_OUT(31 DOWNTO 0);
--		DataMEM <= MEM_WB_OUT(68 DOWNTO 37);
--		rd1 <= ReadData1Out; 
--		rd2 <= ReadData2Out;
--		rd <= readDataOut;
--		ADDR <= EX_MEM_OUT(44 DOWNTO 37);
--		dataWrite <= EX_MEM_OUT(70);
--		MTR <= MEM_WB_OUT(69);
--		ALUR <= EX_MEM_OUT(36 DOWNTO 5);
--		FORA <= ForwardA;
--		FORB <= ForwardB;
--		c0 <= clk0;
--		c1 <= clk1;
--		c2 <= clk2;
--		c3 <= clk3;
--		jumpp <= Jump;
--		dstReg <= MEM_WB_OUT(4 downto 0);
--		idex_rs <= ID_EX_OUT(14 DOWNTO 10);
--		idex_rt <= ID_EX_OUT(9 DOWNTO 5);
--		ExMem_rd <= EX_MEM_OUT(4 DOWNTO 0); 
--		MemWb_rd <= MEM_WB_OUT(4 DOWNTO 0);
--		ExMem_RegWrite <= EX_MEM_OUT(40);
--		MemWb_RegWrite <= MEM_WB_OUT(70);
--		idexRD2 <= ID_EX_OUT(78 downto 47);
--		dataMemread <= EX_MEM_OUT(69);
		
END RTL;