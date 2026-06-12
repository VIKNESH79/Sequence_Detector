`timescale 1ns/1ps

module seq_detect_melay_overlapping_tb;
reg clk,din,reset;
wire y;
seq_detect_melay_overlapping dut(.clk(clk), .reset(reset), .din(din), .y(y));

initial begin
    clk = 0;
    reset = 0;
    din = 0;
    $dumpfile("seq_detect_melay_overlapping.vcd");
    $dumpvars(0,seq_detect_melay_overlapping_tb);
    $monitor($time," reset = %b din = %b y = %b ",reset,din,y);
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