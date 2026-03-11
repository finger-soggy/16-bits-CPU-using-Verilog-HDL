module ALU(clk, en, instr, alu_out, A, B);
	input clk, en;
	input[15:0] instr;
	input[15:0] A, B;
	output[15:0] alu_out;
	reg[15:0] result;
	
	always @(posedge clk) begin
		if (en) begin
			casex (instr[15:8])
				8'hx0: result <= A+B;
				8'hx1: result <= A-B;
				8'hf2: result <= A+1;
				8'hf3: result <= A-1;
				8'hf4: result <= ~A;
				8'hf5: result <= A << 1;
				8'hf6: result <= A >> 1;
				8'hf7: result <= {A[14:0], A[15]};
				8'hf8: result <= {A[0], A[15:1]};
				8'hxA: result <= A & B;
				8'hxB: result <= A | B;
				8'hxC: result <= A ^ B;
				8'hxD: result <= A ^~ B;
			endcase
		end
		else
			result <= 16'bz;
	end
	
	assign alu_out = result;
endmodule