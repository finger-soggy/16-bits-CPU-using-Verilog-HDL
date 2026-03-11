module ROM(clk, read, addr, data_out);
	input clk, read;
	input[7:0] addr;
	output[15:0] data_out;
	reg[15:0] data_out;
	
	always @(posedge clk) begin
		if (read) begin
			case (addr)
				8'h00: data_out <= 16'h2000; 	//ADD ACC, #0500H
				8'h01: data_out <= 16'h0500; 	
				8'h02: data_out <= 16'h0f5f;	//MOV R5, ACC
				8'h03: data_out <= 16'h0005;	//ADD ACC, R5
				8'h04: data_out <= 16'h0105;	//SUB ACC, R5
				8'h05: data_out <= 16'h2B00;	//ORL ACC, #A0BCH
				8'h06: data_out <= 16'hA0BC;	
				8'h07: data_out <= 16'h4f10;	//MOV 10H, ACC
				8'h08: data_out <= 16'h3010;	//MOV R0, 10H
				8'h09: data_out <= 16'h5fff;	//MOV 0FFH, #1234H
				8'h0a: data_out <= 16'h1234;
				8'h0b: data_out <= 16'h3fff;	//MOV ACC, 0FFH
				8'h0c: data_out <= 16'h1010;	//ADD ACC, 10H
				8'h0d: data_out <= 16'hF200;  	//INC R0
				8'h0e: data_out <= 16'hF300;	//DEC R0
				8'h0f: data_out <= 16'h0A01;	//ANL ACC, R1
				8'h10: data_out <= 16'h1B10;	//ORL ACC, 10H
				8'h11: data_out <= 16'hF400; 	//CPL R0
				8'h12: data_out <= 16'hF500; 	//R0 << 1
				8'h13: data_out <= 16'hF600; 	//R0 >> 1
				8'h14: data_out <= 16'h2C00;  	//XOR ACC, #f0f0H
				8'h15: data_out <= 16'hf0f0;	
				8'h16: data_out <= 16'h2D00;	//XNOR ACC, #0AA0H
				8'h17: data_out <= 16'h0aa0;
				8'h18: data_out <= 16'hf40f; 	//CPL ACC
				8'h19: data_out <= 16'hf60f; 	//ACC >> 1
				8'h1a: data_out <= 16'hf70f;	//ROTATE ACC LEFT
				8'h1b: data_out <= 16'hf80f;	//ROTATE ACC RIGHT
				
				
			endcase
		end
		else
			data_out <= 16'bz;
	end
endmodule
