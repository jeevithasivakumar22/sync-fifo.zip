`timescale 1ns/1ps

module fifo_tb;

reg clk, rst, wr_en, rd_en;
reg [3:0] data_in;
wire [3:0] data_out;
wire full, empty;

fifo uut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #5 clk = ~clk;

integer i;

initial begin
    $dumpfile("fifo.vcd");
    $dumpvars(0, fifo_tb);

    clk = 0;
    rst = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    #12 rst = 0;

    // Write 8 data values
    for (i = 0; i < 8; i = i + 1) begin
        @(negedge clk);
        wr_en = 1;
        data_in = i + 1;
    end

    @(negedge clk);
    wr_en = 0;
    rd_en = 1;

    // Read 8 data values
    repeat (8) @(negedge clk);

    rd_en = 0;
    #10 $finish;
end

endmodule
