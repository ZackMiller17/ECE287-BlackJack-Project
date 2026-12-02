module seven_segment_negative(result_is_negative,seg);

input result_is_negative;
output reg [6:0]seg; // a, b, c, d, e, f, g

always @(*)
begin
	if (result_is_negative)
		seg = 7'b0111111;
	else
		seg = 7'b1111111;
end


endmodule