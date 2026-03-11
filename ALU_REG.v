module ALU_REG(clk, loadA, loadB, data_in, A, B);
	input clk, loadA, loadB;
	input[15:0] data_in;
	output[15:0] A, B;
	reg[15:0] regA, regB;
	
	always @(posedge clk) begin
		if (loadA)
			regA <= data_in;
		
		if (loadB)
			regB <= data_in;
	end
	
	assign A = regA;
	assign B = regB;
endmodule
