module full_adder (
  input wire a,
  input wire b,
  input wire cin,
  input wire sum,
  input wire cout
);
  assign sum = a ^ b ^ cin;
  assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
