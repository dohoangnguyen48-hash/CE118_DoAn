library verilog;
use verilog.vl_types.all;
entity test_CORDIC is
    port(
        Done            : out    vl_logic;
        Start           : in     vl_logic;
        CLK             : in     vl_logic;
        Z               : in     vl_logic_vector(15 downto 0);
        Cos             : out    vl_logic_vector(15 downto 0);
        i               : out    vl_logic_vector(3 downto 0);
        Sin             : out    vl_logic_vector(15 downto 0);
        State           : out    vl_logic_vector(3 downto 0)
    );
end test_CORDIC;
