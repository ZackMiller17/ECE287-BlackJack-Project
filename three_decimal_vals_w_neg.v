module three_decimal_vals_w_neg (
input [7:0]val,
output [6:0]seg7_neg_sign,
output [6:0]seg7_dig0,
output [6:0]seg7_dig1,
output [6:0]seg7_dig2

);

//reg [7:0] seg7_dig0;
//reg [7:0] seg7_dig1;
//reg [7:0] seg7_dig2;
//reg result_is_negative;

reg [7:0]twos_comp;
reg [4:0]result_hundred_digit;
reg [4:0]result_ten_digit;
reg [4:0]result_one_digit;
reg result_is_negative;

/* convert the binary value into 4 signals */

always @(*)
begin
	  result_is_negative = val[7];
	  
	  if (val[7] == 1'b1) 
	  begin
			twos_comp = ~val + 1;
		end
		
		else
		begin
			twos_comp = val;
		
		end
		result_one_digit = twos_comp % 10;
		result_ten_digit = (twos_comp / 10);
		result_hundred_digit = (twos_comp / 100);
	  
	   
	  
end

seven_segment msb(
.val(result_ten_digit), 
.seg(seg7_dig1)
);

seven_segment lsb(
.val(result_one_digit), 
.seg(seg7_dig0)
);

seven_segment hund(
.val(result_hundred_digit), 
.seg(seg7_dig2)
);
seven_segment_negative neg(
.result_is_negative(result_is_negative), 
.seg(seg7_neg_sign)
);

endmodule