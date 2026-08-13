module RegisterFile (

input logic         clk,
input logic         write_en,
input logic [4:0]   read_addr0,
input logic [4:0]   read_addr1,
input logic [4:0]   write_addr,
input logic [31:0]  write_data,

output logic [31:0] read_data0,
output logic [31:0] read_data1

);

    logic [31:0] regs [31:0];
    assign read_data0 = (read_addr0 == 5'd0) ? 32'd0 : regs[read_addr0];
    assign read_data1 = (read_addr1 == 5'd0) ? 32'd0 : regs[read_addr1];

    always_ff @(posedge clk)
    begin
        if (write_en && write_addr != 0)
            regs[write_addr] <= write_data;
    end

endmodule

