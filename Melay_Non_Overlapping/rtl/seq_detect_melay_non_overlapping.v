// sequence : 10111
module seq_detect_melay_non_overlapping(clk,din,reset,y);
input clk,reset,din;
output y;
reg [2:0] state,next_state;
parameter s0 = 3'b000, s1 = 3'b001, s2 = 3'b010, s3 = 3'b011, s4 = 3'b100;

assign y = (state == s4) && din;
always @(posedge clk or posedge reset) begin
    if(reset) state <= s0;
    else state <= next_state;
end
always @(*) begin
    case (state)
       s0 : next_state = (din) ? s1 : s0;
       s1 : next_state = (din) ? s1 : s2;
       s2 : next_state = (din) ? s3 : s0;
       s3 : next_state = (din) ? s4 : s2;
       s4 : next_state = (din) ? s0 : s2;
        default: next_state = s0;
    endcase
end
endmodule