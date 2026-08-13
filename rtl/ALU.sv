module ALU
(
  input  logic [31:0] a,
  input  logic [31:0] b,
  input  logic [3:0]  alu_fn,
  output logic [31:0] y,
  output logic        zero
);

  always_comb begin
    case (alu_fn)
      4'd0: y = a + b;   // ADD
      4'd1: y = a - b;   // SUB
      4'd2: y = a & b;   // AND
      4'd3: y = a | b;   // OR
      4'd4: y = a ^ b;   // XOR
      default: y = 32'd0;
    endcase
  end

  assign zero = (y == 32'd0);

endmodule