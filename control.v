module control(clk, reset, instr, read_rom, read_reg, write_reg, read_ram, write_ram, loadIR, update_PC, selMUX, addr, loadA, loadB, alu_en);
	input clk, reset;
	input[15:0] instr;
	output read_rom, loadIR, update_PC, read_reg, write_reg, loadA, loadB, alu_en, read_ram, write_ram;
	reg read_rom, loadIR, update_PC, read_reg, write_reg, loadA, loadB, alu_en, read_ram, write_ram;
	output[7:0] addr;
	reg[7:0] addr;
	output[1:0] selMUX;
	reg[1:0] selMUX;
	reg[4:0] present, next;
	parameter decode_reg = 5'd4, decode_addr = 5'd3,  decode_imm = 5'd5, arithmetic_op = 5'd6, writeback = 5'd7,
	REGMOV = 5'd8, loadB1 = 5'd9, RAMMOV = 5'd10, CHECKRAMMOV = 5'd11, loadACC1 = 5'd27, loadACC2 = 5'd28, 
	CHECKWRITEBACK = 5'd29, CHECKREGMOV = 5'd30, CHECKIMMMOV = 5'd31; 
	
	initial present <= 5'b00000;
	
	always @(present) begin
		case (present)
			5'b00000: begin
				read_rom <= 1'b1;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				selMUX <= 2'b01;
				addr <= 8'bz;
				next <= 5'b00001;
			end
			5'b00001: begin
				read_rom <= 1'b0;
				loadIR <= 1'b1;
				read_reg <= 1'b0;
				write_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b1;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				addr <= 8'bz;
				selMUX <= 2'bz;
				next <= 5'b00010;
			end
			
			5'b00010: begin
				case (instr[15:12])
					4'b0000: begin 
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'bz;
						addr <= 8'bz;
						next <= decode_reg;
					end
					
					4'b0001: begin 
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'bz;
						addr <= 8'bz;
						next <= decode_addr;
					end
					4'b0010: begin
						read_rom <= 1'b1;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b01;
						addr <= 8'bz;
						next <= decode_imm;
					end
					
					4'b0011: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b1;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b11;
						addr <= instr[7:0];
						next <= REGMOV;
					end
					
					4'b0100: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b1;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b10;
						addr <= instr[11:8];
						next <= RAMMOV;
					end
					
					4'b0101: begin
						read_rom <= 1'b1;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b1;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b01;
						addr <= 8'bz;
						next <= decode_addr;
					end
					
					4'b1111: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b1;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b10;
						addr <= instr[3:0];
						next <= loadACC2;
					end
				endcase
			end
			
			decode_reg: begin
				case (instr[11:8]) 
				
					4'b1111: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b1;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b10;
						addr <= instr[3:0];
						next <= REGMOV;
					end
					
					default: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b1;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b10;
						addr <= instr[3:0];
						next <= loadB1;
					end
				endcase
			end
			
			decode_addr: begin
				case (instr[11:8])
					4'b1111: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b1;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'bz;
						addr <= instr[7:0];
						next <= CHECKRAMMOV;
					end
					
					default: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b1;
						write_ram <= 1'b0;
						update_PC <= 1'b0;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						selMUX <= 2'b11;
						addr <= instr[7:0];
						next <= loadB1;
					end
				endcase
			end
			
			decode_imm: begin
				case (instr[11:8]) 
					4'b1111: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b1;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b1;
						loadA <= 1'b0;
						loadB <= 1'b0;
						alu_en <= 1'b0;
						addr <= instr[7:0];
						selMUX <= 2'bz;
						next <= CHECKIMMMOV;
					end
					
					default: begin
						read_rom <= 1'b0;
						loadIR <= 1'b0;
						write_reg <= 1'b0;
						read_reg <= 1'b0;
						read_ram <= 1'b0;
						write_ram <= 1'b0;
						update_PC <= 1'b1;
						loadA <= 1'b0;
						loadB <= 1'b1;
						alu_en <= 1'b0;
						addr <= 8'bz;
						selMUX <= 2'bz;
						next <= loadACC1;
					end
				endcase
			end
			
			
			loadB1: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b1;
				alu_en <= 1'b0;
				addr <= 8'bz;
				selMUX <= 2'bz;
				next <= loadACC1;
			end
			
			loadACC1: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b1;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				addr <= 8'b1111;
				selMUX <= 2'b10;
				next <= loadACC2;
			end
			
			loadACC2: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b1;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				addr <= 8'bz;
				selMUX <= 2'bz;
				next <= arithmetic_op;
			end
			
			arithmetic_op: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b1;
				addr <= 8'bz;
				selMUX <= 2'b00;
				next <= writeback;
			end
			
			REGMOV: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b1;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				if (instr[15:12] == 4'b0011) 
					addr <= instr[11:8];
				else
					addr <= instr[7:4];
				selMUX <= 2'bz;
				next <= CHECKREGMOV;
			end
			
			RAMMOV: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b1;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				selMUX <= 2'bz;
				addr <= instr[7:0];
				next <= CHECKRAMMOV;
			end
			
			CHECKREGMOV: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b1;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				if (instr[15:12] == 4'b0011) 
					addr <= instr[11:8];
				else
					addr <= instr[7:4];
				selMUX <= 2'b10;
				next <= 5'b00000;
			end
			
			CHECKRAMMOV: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b0;
				read_ram <= 1'b1;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				selMUX <= 2'b11;
				addr <= instr[7:0];
				next <= 5'b00000;
			end
			
			CHECKIMMMOV: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b1;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				addr <= instr[7:0];
				selMUX <= 2'b10;
				next <= 5'b00000;
			end
			
			writeback: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b1;
				read_reg <= 1'b0;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				addr <= 8'b00001111;
				selMUX <= 2'bz;
				next <= CHECKWRITEBACK;
			end
			
			CHECKWRITEBACK: begin
				read_rom <= 1'b0;
				loadIR <= 1'b0;
				write_reg <= 1'b0;
				read_reg <= 1'b1;
				read_ram <= 1'b0;
				write_ram <= 1'b0;
				update_PC <= 1'b0;
				loadA <= 1'b0;
				loadB <= 1'b0;
				alu_en <= 1'b0;
				addr <= 8'b1111;
				selMUX <= 2'b10;
				next <= 5'b00000;
			end
			
		endcase
	end
	
	always @(negedge clk) begin
		if (reset)
			present <= 5'b00000;
		else
			present <= next;
	end
	

endmodule
