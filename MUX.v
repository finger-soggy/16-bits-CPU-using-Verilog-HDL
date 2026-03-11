module MUX(sel, clk, ROM_out, reg_out, ALU_out, RAM_out, data_out);
	input clk;
	input[1:0] sel;
	input[15:0] ROM_out, reg_out, ALU_out, RAM_out;
	output[15:0] data_out;
	reg[15:0] data_out;
	
	always @(negedge clk) begin
		case (sel) 
			2'b00: data_out <= ALU_out;
			2'b01: data_out <= ROM_out;
			2'b10: data_out <= reg_out;
			2'b11: data_out <= RAM_out;
			default: data_out <= data_out;
		endcase
	end
endmodule
