module cpu_top_dut;

  reg clk;
  reg rst;

  // instantiate top
  cpu_top dut (
    .clk(clk),
    .rst(rst)
  );

  // clock generation
  always #5 clk = ~clk;

  initial begin
    clk = 0;
    rst = 1;
    #20 rst = 0; // release reset
  end

endmodule