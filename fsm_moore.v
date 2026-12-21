//This is the code for 101 overlap moore FSM that detects 1 whenever the bit sequence 101 is detected.
module fsm (
  input wire clk,
  input wire rst_n,
  input wire din,
  output reg detected
);
  localparam s0 = 2'b00;
             s1 = 2'b01;
             s2 = 2'b10;
             s3 = 2'b11;
  reg [1:0] state, next_state;
  
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      state <= s0;
    else
      state <= next_state;
  end

  always @(*) begin
    case (state)
      s0: next_state = din ? s1 : s0;
      s1: next_state = din ? s1 : s2;
      s2: next_state = din ? s3 : s0;
      s3: next_state = din ? s1 : s2;
      default: next_state = s0;
    endcase
  end

  always @(*) begin
    detected = (state == s3);
  end
endmodule
