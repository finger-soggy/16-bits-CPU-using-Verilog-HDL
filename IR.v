module IR(clk, loadIR, instr_in, instr_out);
	input clk, loadIR;
	input[15:0] instr_in;
	output[15:0] instr_out;
	reg[15:0] current_instr;
	
	initial begin
		current_instr <= 16'd0;
	end
	always @(posedge clk) begin
		if (loadIR == 1'b1) begin
			current_instr <= instr_in;
		end

	end
	
	assign instr_out = current_instr;
endmodule
