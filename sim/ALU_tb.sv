`timescale 1ns/1ps

module ALU_tb;

  logic [31:0] a, b;
  logic [3:0]  alu_fn;
  logic [31:0] y;
  logic        zero;

  ALU dut (
    .a(a),
    .b(b),
    .alu_fn(alu_fn),
    .y(y),
    .zero(zero)
  );

  initial begin
    $dumpfile("waveforms/ALU.vcd");
    $dumpvars(0, ALU_tb);

    a = 32'd10; b = 32'd5; alu_fn = 4'd0; #10;
    $display("ADD: a=%0d b=%0d alu_fn=%0d y=%0d", a, b, alu_fn, y);
    if (y !== 32'd15) $fatal(1, "ADD failed");

    a = 32'd10; b = 32'd5; alu_fn = 4'd1; #10;
    $display("SUB: a=%0d b=%0d alu_fn=%0d y=%0d", a, b, alu_fn, y);
    if (y !== 32'd5) $fatal(1, "SUB failed");

    a = 32'hF0F0; b = 32'h0FF0; alu_fn = 4'd2; #10;
    $display("AND: a=%h b=%h alu_fn=%0d y=%h", a, b, alu_fn, y);
    if (y !== 32'h00F0) $fatal(1, "AND failed");

    a = 32'hF0F0; b = 32'h0FF0; alu_fn = 4'd3; #10;
    $display("OR:  a=%h b=%h alu_fn=%0d y=%h", a, b, alu_fn, y);
    if (y !== 32'hFFF0) $fatal(1, "OR failed");

    a = 32'hF0F0; b = 32'h0FF0; alu_fn = 4'd4; #10;
    $display("XOR: a=%h b=%h alu_fn=%0d y=%h", a, b, alu_fn, y);
    if (y !== 32'hFF00) $fatal(1, "XOR failed");

    a = 32'd5; b = 32'd5; alu_fn = 4'd1; #10;
    $display("ZERO: a=%0d b=%0d alu_fn=%0d y=%0d zero=%b", a, b, alu_fn, y, zero);
    if (zero !== 1'b1) $fatal(1, "ZERO flag failed");

    $display("All ALU tests passed!");
    $finish;
  end

endmodule