module d_flip_flop(
    input clk,
    input reset,
    input D,
    output reg Q
 );

 always @(posedge clk) begin
   if (reset)
      Q <= 1'b0;
   else
      Q <= D;
 end

 endmodule

 module counter_top #(
    parameter CLK_DIVISOR = 50_000_000
 )(
    input clk,
    input reset,
    output reg [6:0] seg,
    output wire dp,
    output [7:0] an
 );

 // 100 MHz clock divider
 reg [25:0] clk_div;
 reg enable;

 always @(posedge clk) begin
   if (reset) begin
      clk_div <= 0;
      enable <= 0;
   end
   else if (clk_div == CLK_DIVISOR - 1) begin
      clk_div <= 0;
      enable <= 1;
   end
   else begin
      clk_div <= clk_div + 1;
      enable <= 0;
   end
 end

 // 4-bit counter
 wire [3:0] count;
 wire [3:0] D;

 assign D[0] = count[0] ^ enable;
 assign D[1] = count[1] ^ (enable & count[0]);
 assign D[2] = count[2] ^ (enable & count[1] & count[0]);
 assign D[3] = count[3] ^ (enable & count[2] & count[1] & count[0]);

 d_flip_flop FF0(clk, reset, D[0], count[0]);
 d_flip_flop FF1(clk, reset, D[1], count[1]);
 d_flip_flop FF2(clk, reset, D[2], count[2]);
 d_flip_flop FF3(clk, reset, D[3], count[3]);

 // 7-segment decoder
 always @(*) begin

   case(count)

       4'h0: seg = 7'b1000000;
       4'h1: seg = 7'b1111001;
       4'h2: seg = 7'b0100100;
       4'h3: seg = 7'b0110000;
       4'h4: seg = 7'b0011001;
       4'h5: seg = 7'b0010010;
       4'h6: seg = 7'b0000010;
       4'h7: seg = 7'b1111000;
       4'h8: seg = 7'b0000000;
       4'h9: seg = 7'b0010000;
       4'hA: seg = 7'b0001000;
       4'hB: seg = 7'b0000011;
       4'hC: seg = 7'b1000110;
       4'hD: seg = 7'b0100001;
       4'hE: seg = 7'b0000110;
       4'hF: seg = 7'b0001110;

       default: seg = 7'b1111111;

   endcase

 end

 // Decimal point OFF
 assign dp = 1'b1;

 // Enable only the first display digit
 assign an = 8'b11111110;

 endmodule
