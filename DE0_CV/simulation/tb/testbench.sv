`timescale 1ns/100ps

module testbench;
  logic clk;
  logic rst;
  
  RISCV_Core u_RISCV(
	  .clk (clk ),
	  .rst (rst )
  );
  
  initial begin
    clk = 0; rst = 1;
    #15 rst = 0;
    #1000 $stop;
  end
  
  always #10 clk = ~clk;
	
endmodule