//This is the code for 4bit serial in parallel out shift register
module shift_reg (
  input wire clk,
  input wire rst_n,
  input wire serial_in,
  output reg [3:0] q
);
  always @(posedge clk or nededge rst_n) begin
    if (!rst_n)
      q <= 4'b0000;
    else
      q <= {q[2:0], serial_in};
  end
endmodule
