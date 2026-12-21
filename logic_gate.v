module logic_gates(
  input wire a,
  input wire b,
  output wire y_and,
  output wire y_or,
  output wire y_xor,
  output wire y_not_a
);
  assign y_and = a & b;
  assign y_or = a | b;
  assign y_xor = a ^ b;
  assign y_not_a = ~a;
endmodule
