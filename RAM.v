module RAM(clk, read, write, addr, data_in, data_out);
	input clk, read, write;
	input[7:0] addr;
	input[15:0] data_in;
	output[15:0] data_out;
	reg[15:0] data_out, memory[255:0];
	
	always @(posedge clk) begin
		if (write)
			memory[addr] <= data_in;
		
		if (read)
			data_out <= memory[addr];
		else
			data_out <= 16'bz;
	end
endmodule
