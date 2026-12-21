module decoder3_8 (
  input wire en,
  input wire [2:0] in,
  output reg [7:0] out
);
  always @(*) begin
    if (en)
      out = 8'b0000_0001 << in;
    else
      out = 8'b0000_0000;
  end
endmodule
