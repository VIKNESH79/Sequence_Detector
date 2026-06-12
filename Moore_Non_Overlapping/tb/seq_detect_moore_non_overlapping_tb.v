`timescale 1ps/1ps

module seq_detect_moore_non_overlapping_tb;
reg din,clk,reset;
wire y;

seq_detect_moore_non_overlapping dut(.din(din), .clk(clk), .reset(reset), .y(y));

initial begin
    clk = 0;
    reset = 0;
    din = 0;
    $dumpfile("seq_detect_moore_non_overlapping.vcd");
    $dumpvars(0,seq_detect_moore_non_overlapping_tb);
    $monitor($time," din = %b reset = %b y = %b ",din,reset,y);
end

always #5 clk = ~clk;

initial begin
    #1 reset = 1;
    #1 reset = 0;
    #10 din = 1;
    #10 din = 0;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 0;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 1;
    #10 $finish;
    end

endmodule