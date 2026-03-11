module reg_file (clk, data_in, data_out, write_reg, read_reg, addr);
	input clk, write_reg, read_reg;
	input[3:0] addr;
	input[15:0] data_in;
	output reg[15:0] data_out;
	reg[15:0] memory[15:0];
	
	always @(posedge clk) begin
		if (write_reg) begin
			memory[addr] <= data_in;
		end
		
		if (read_reg) begin
			data_out <= memory[addr];
		end
		else 
			data_out <= 16'bz; 
		
	end
endmodule
