module shuffler(
    input        clk,
    input        rst,          
    input        start,        // begin a shuffle
    input        deck_ready,   
    output reg   swap_en,      
	output reg [5:0] swap_i,   
    output reg [5:0] swap_j,   
    output       done          // when shuffle is finished
);

// LFSR
reg [15:0] lfsr;

always @(posedge clk or negedge rst)
begin
	if (rst == 1'b0)
		lfsr <= 16'hACE1;
	else
		lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
end

wire [5:0] cand = lfsr[5:0];   // candidate value(0 through 63)

// FSM signals and parameters
reg [2:0] S;
reg [2:0] NS;
parameter START = 3'd0,  
          PICK  = 3'd1,   
          SWAP  = 3'd2,   
          DONE  = 3'd3,   
          ERROR = 3'd4;


reg [5:0] i;

assign done = (S == DONE);


always @(posedge clk or negedge rst)
begin
	if (rst == 1'b0)
		S <= START;
	else
		S <= NS;
end


always @(*)
begin
	case (S)
		START: if (start == 1'b1 && deck_ready == 1'b1)
					NS = PICK;
				 else
					NS = START;

		PICK:  if (cand <= i)          // allows cand values less than the current position
					NS = SWAP;
				 else
					NS = PICK;          // cand value is too big try the next LFSR value

		SWAP:  if (i == 6'd1)   
					NS = DONE;
				 else
					NS = PICK;

		DONE:  NS = START;

		default: NS = ERROR;
	endcase
end


always @(posedge clk or negedge rst)
begin
	if (rst == 1'b0)
	begin
		swap_en <= 1'b0;
		swap_i  <= 6'd0;
		swap_j  <= 6'd0;
		i       <= 6'd51;
	end
	else
	begin
		case (S)
			START: begin
				swap_en <= 1'b0;
				i       <= 6'd51;      
			end

			PICK: begin
				if (cand <= i)          
				begin
					swap_i  <= i;
					swap_j  <= cand;
					swap_en <= 1'b1;    
				end
			end

			SWAP: begin
				swap_en <= 1'b0;
				if (i != 6'd1)
					i <= i - 6'd1;
			end
		endcase
	end
end

endmodule
