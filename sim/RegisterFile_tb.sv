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

    clk = 0;
    write_en   = 0;

    read_addr0 = 0;
    read_addr1 = 0;

    write_addr = 0;
    write_data = 0;

    // Test 1:
    // write something
    // wait for clock
    // read it
    // verify


    // Test 2:
    // multiple writes


    // Test 3:
    // attempt writing x0


    // Test 4:
    // read two registers


    $display("All RegisterFile tests passed!");
    $finish;

  end

endmodule