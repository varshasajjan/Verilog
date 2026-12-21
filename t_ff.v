module t_ff (
  input wire clk,
  input wire rst_n,
  input wire t,
  input wire q,
  output wire q_bar
);
  always @(posedge clk) begin
    if(!rst_n)
      q <= 1'b0;
    else if (t)
      q <= ~q;
    else
      q <= q;
  end
  assign q_bar = ~q;
endmodule
