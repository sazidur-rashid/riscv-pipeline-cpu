`timescale 1ns/1ps

module RegisterFile_tb;

  // Inputs to DUT
  logic clk;
  logic write_en;

  logic [4:0] read_addr0;
  logic [4:0] read_addr1;

  logic [4:0] write_addr;
  logic [31:0] write_data;

  // Outputs from DUT
  logic [31:0] read_data0;
  logic [31:0] read_data1;

  // Random test variables
  logic [31:0] reference_regs [1:31];
  integer i;
  integer random_addr;
  logic [31:0] random_data;


  // Device Under Test
  RegisterFile dut (

    .clk(clk),
    .write_en(write_en),
    .read_addr0(read_addr0),
    .read_addr1(read_addr1),

    .write_addr(write_addr),
    .write_data(write_data),

    .read_data0(read_data0),
    .read_data1(read_data1)

  );


  // Clock generation
  always begin
    #5;
    clk = ~clk;
  end


  initial begin

    $dumpfile("waveforms/RegisterFile.vcd");
    $dumpvars(0, RegisterFile_tb);

    clk = 0;
    write_en   = 0;

    read_addr0 = 0;
    read_addr1 = 0;

    write_addr = 0;
    write_data = 0;

    // Test 1: Basic write and read

    write_en = 1;
    write_addr = 5'd5;
    write_data = 32'd123;

    @(posedge clk);
    #1;

    write_en = 0;
    read_addr0 = 5'd5;
    #1;

    if (read_data0 !== 32'd123) begin
      $display("TEST 1 FAILED");
      $finish;
    end

    $display("TEST 1 PASSED");


    // Test 2: Multiple writes

    write_en = 1;

    write_addr = 5'd1;
    write_data = 32'd10;
    @(posedge clk);
    #1;

    write_addr = 5'd2;
    write_data = 32'd20;
    @(posedge clk);
    #1;

    write_addr = 5'd3;
    write_data = 32'd30;
    @(posedge clk);
    #1;

    write_en = 0;

    read_addr0 = 5'd1;
    #1;
    if (read_data0 !== 32'd10) begin
      $display("TEST 2 FAILED: x1");
      $finish;
    end

    read_addr0 = 5'd2;
    #1;
    if (read_data0 !== 32'd20) begin
      $display("TEST 2 FAILED: x2");
      $finish;
    end

    read_addr0 = 5'd3;
    #1;
    if (read_data0 !== 32'd30) begin
      $display("TEST 2 FAILED: x3");
      $finish;
    end

    $display("TEST 2 PASSED");


    // Test 3: x0 should stay zero

    write_en = 1;
    write_addr = 5'd0;
    write_data = 32'd999;

    @(posedge clk);
    #1;

    write_en = 0;
    read_addr0 = 5'd0;
    #1;

    if (read_data0 !== 32'd0) begin
      $display("TEST 3 FAILED");
      $finish;
    end

    $display("TEST 3 PASSED");


    // Test 4: Read from both ports

    write_en = 1;

    write_addr = 5'd10;
    write_data = 32'd111;
    @(posedge clk);
    #1;

    write_addr = 5'd20;
    write_data = 32'd222;
    @(posedge clk);
    #1;

    write_en = 0;

    read_addr0 = 5'd10;
    read_addr1 = 5'd20;
    #1;

    if (read_data0 !== 32'd111 || read_data1 !== 32'd222) begin
      $display("TEST 4 FAILED");
      $finish;
    end

    $display("TEST 4 PASSED");


    // Test 5: Overwrite a register

    write_en = 1;
    write_addr = 5'd7;
    write_data = 32'd100;

    @(posedge clk);
    #1;

    write_data = 32'd200;

    @(posedge clk);
    #1;

    write_en = 0;
    read_addr0 = 5'd7;
    #1;

    if (read_data0 !== 32'd200) begin
      $display("TEST 5 FAILED");
      $finish;
    end

    $display("TEST 5 PASSED");


    // Test 6: Write disabled

    write_en = 1;
    write_addr = 5'd9;
    write_data = 32'd555;

    @(posedge clk);
    #1;

    write_en = 0;
    write_data = 32'd999;

    @(posedge clk);
    #1;

    read_addr0 = 5'd9;
    #1;

    if (read_data0 !== 32'd555) begin
      $display("TEST 6 FAILED");
      $finish;
    end

    $display("TEST 6 PASSED");


    // Test 7: First and last registers

    write_en = 1;

    write_addr = 5'd1;
    write_data = 32'd1111;
    @(posedge clk);
    #1;

    write_addr = 5'd31;
    write_data = 32'd3131;
    @(posedge clk);
    #1;

    write_en = 0;

    read_addr0 = 5'd1;
    #1;
    if (read_data0 !== 32'd1111) begin
      $display("TEST 7 FAILED: x1");
      $finish;
    end

    read_addr0 = 5'd31;
    #1;
    if (read_data0 !== 32'd3131) begin
      $display("TEST 7 FAILED: x31");
      $finish;
    end

    $display("TEST 7 PASSED");


    // Test 8: Full 32-bit value

    write_en = 1;
    write_addr = 5'd12;
    write_data = 32'hFFFFFFFF;

    @(posedge clk);
    #1;

    write_en = 0;
    read_addr0 = 5'd12;
    #1;

    if (read_data0 !== 32'hFFFFFFFF) begin
      $display("TEST 8 FAILED");
      $finish;
    end

    $display("TEST 8 PASSED");


    // Random Test 1: Random writes and reads

    for (i = 1; i < 32; i = i + 1) begin

      random_data = $urandom;

      write_en = 1;
      write_addr = i;
      write_data = random_data;

      @(posedge clk);
      #1;

      reference_regs[i] = random_data;
    end

    write_en = 0;

    for (i = 0; i < 20; i = i + 1) begin

      random_addr = $urandom_range(1, 31);
      read_addr0 = random_addr;

      #1;

      if (read_data0 !== reference_regs[random_addr]) begin
        $display("RANDOM TEST 1 FAILED");
        $display("Register: x%0d", random_addr);
        $display("Expected: %h", reference_regs[random_addr]);
        $display("Got:      %h", read_data0);
        $finish;
      end
    end

    $display("RANDOM TEST 1 PASSED");


    // Random Test 2: Two random read ports

    for (i = 0; i < 30; i = i + 1) begin

      read_addr0 = $urandom_range(1, 31);
      read_addr1 = $urandom_range(1, 31);

      #1;

      if (read_data0 !== reference_regs[read_addr0]) begin
        $display("RANDOM TEST 2 FAILED: port 0");
        $finish;
      end

      if (read_data1 !== reference_regs[read_addr1]) begin
        $display("RANDOM TEST 2 FAILED: port 1");
        $finish;
      end
    end

    $display("RANDOM TEST 2 PASSED");


    $display("All RegisterFile tests passed!");
    $finish;

  end

endmodule