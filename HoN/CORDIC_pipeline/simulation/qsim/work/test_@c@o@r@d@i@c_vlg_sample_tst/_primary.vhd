library verilog;
use verilog.vl_types.all;
entity test_CORDIC_vlg_sample_tst is
    port(
        CLK             : in     vl_logic;
        Start           : in     vl_logic;
        Z               : in     vl_logic_vector(15 downto 0);
        sampler_tx      : out    vl_logic
    );
end test_CORDIC_vlg_sample_tst;
