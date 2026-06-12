module seq_detect_moore_overlapping(din,clk,reset,y);
input din,clk,reset;
output y;
reg [2:0] state,next_state;

localparam s0 = 3'b000, s1 = 3'b001, s2 = 3'b010, s3 = 3'b011, s4 = 3'b100, s5  = 3'b101;

assign y = (state == s5);

always @(posedge clk or posedge reset) begin
    if(reset) state <= s0;
    else state <= next_state;
end

always @(*) begin
    next_state = s0;
    case(state)
    s0 : next_state = din ? s1 : s0;
    s1 : next_state = din ? s1 : s2;
    s2 : next_state = din ? s3 : s0;
    s3 : next_state = din ? s4 : s2;
    s4 : next_state = din ? s5 : s2;
    s5 : next_state = din ? s1 : s2;
    default : next_state = s0;
endcase
end

endmodule