library verilog;
use verilog.vl_types.all;
entity MIPSProcessor_vlg_sample_tst is
    port(
        enable          : in     vl_logic;
        GClock          : in     vl_logic;
        GReset          : in     vl_logic;
        InstrSelect     : in     vl_logic_vector(2 downto 0);
        ValueSelect     : in     vl_logic_vector(2 downto 0);
        sampler_tx      : out    vl_logic
    );
end MIPSProcessor_vlg_sample_tst;
