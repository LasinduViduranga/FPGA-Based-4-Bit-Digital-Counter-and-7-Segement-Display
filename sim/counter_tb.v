`timescale 1ns / 1ps

 module counter_tb;

 // Testbench signals
 reg clk;
 reg reset;

 wire [6:0] seg;
 wire dp;
 wire [7:0] an;

 // Instantiate the counter with a small divider
 counter_top #(
     .CLK_DIVISOR(4)
 ) uut (
     .clk(clk),
     .reset(reset),
     .seg(seg),
     .dp(dp),
     .an(an)
 );

 // Generate clock (10 ns period)
 initial begin
    clk = 0;
    forever #5 clk = ~clk;
 end

 // Expected seven-segment patterns
 function [6:0] expected_seg;
    input [3:0] value;

   begin
     case(value)
        4'h0: expected_seg = 7'b1000000;
        4'h1: expected_seg = 7'b1111001;
        4'h2: expected_seg = 7'b0100100;
        4'h3: expected_seg = 7'b0110000;
        4'h4: expected_seg = 7'b0011001;
        4'h5: expected_seg = 7'b0010010;
        4'h6: expected_seg = 7'b0000010;
        4'h7: expected_seg = 7'b1111000;
        4'h8: expected_seg = 7'b0000000;
        4'h9: expected_seg = 7'b0010000;
        4'hA: expected_seg = 7'b0001000;
        4'hB: expected_seg = 7'b0000011;
        4'hC: expected_seg = 7'b1000110;
        4'hD: expected_seg = 7'b0100001;
        4'hE: expected_seg = 7'b0000110;
        4'hF: expected_seg = 7'b0001110;
        default: expected_seg = 7'b1111111;
     endcase
   end
 endfunction

 integer i;

initial begin

  // Initial reset
  reset = 1;

  repeat(2) @(posedge clk);
  #1;

  if (uut.count !== 4'd0)
     $fatal(1, "RESET FAILED");

  $display("RESET SUCCESSFUL");

  @(negedge clk);
  reset = 0;

  // Test counting from 0 to 15
  for (i = 1; i <= 15; i = i + 1) begin

      wait(uut.count == i);
      #1;

      if (seg !== expected_seg(i))
         $fatal(1, "DISPLAY ERROR at count %0d", i);

      $display("Count = %0d, Binary = %04b, Segments = %07b",
           uut.count, uut.count, seg);

  end

  // Test rollover from 15 to 0
  wait(uut.count == 0);
  #1;

  $display("ROLLOVER SUCCESSFUL: 15 -> 0");

  // Test reset during counting
  wait(uut.count == 3);

  @(negedge clk);
  reset = 1;

  @(posedge clk);
  #1;

  if (uut.count !== 4'd0)
     $fatal(1, "RESET DURING COUNTING FAILED");

  $display("RESET DURING COUNTING SUCCESSFUL");

  $display("ALL TESTS PASSED!");

  $finish;

end

endmodule
