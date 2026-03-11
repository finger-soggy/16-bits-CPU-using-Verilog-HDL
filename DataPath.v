module DataPath(clk, reset, traceIR, traceROM, tracePC, tracedata, tracereg, traceRAM, traceAddr, traceALU, traceA, traceB);
	input clk, reset; 
	wire read_rom, loadIR, update_PC, write_reg, read_reg, loadA, loadB, alu_en, read_ram, write_ram;
	wire[1:0] selMUX;
	output[7:0] tracePC, traceAddr;
	output[15:0] traceIR, traceROM, tracedata, tracereg, traceALU, traceA, traceB, traceRAM;
	reg[7:0] PC;
	wire[7:0] PC_current, addr;
	wire[15:0] ROM_out, instr_out, ALU_out, reg_file_out, RAM_out;
	wire[15:0] data, A, B;
	initial PC <= 8'd0;
	always @(negedge clk) begin
		if (reset)
			PC <= 8'd0;
		else if (update_PC)
			PC <= PC + 1;
		else 
			PC <= PC;
	end
	
	control Control_Unit(clk, reset, instr_out, read_rom, read_reg, write_reg, read_ram, write_ram, loadIR, update_PC, selMUX, addr, loadA, loadB, alu_en);
	ROM Code_Memory(clk, read_rom, PC_current, ROM_out);
	RAM Data_Memory(clk, read_ram, write_ram, addr, data, RAM_out);
	IR Instruction_Register(clk, loadIR, data, instr_out);
	reg_file Internal_Registers(clk, data, reg_file_out, write_reg, read_reg, addr);
	ALU alu_unit(clk, alu_en, instr_out, ALU_out, A, B);
	ALU_REG Operands_Storage(clk, loadA, loadB, data, A, B);
	MUX Data_Bus_Multiplexer(selMUX, clk, ROM_out, reg_file_out, ALU_out, RAM_out, data);

	assign PC_current = PC;
	assign traceIR = instr_out;
	assign traceROM = ROM_out;
	assign tracePC = PC;
	assign tracedata = data;
	assign traceAddr = addr;
	assign tracereg = reg_file_out;
	assign traceALU = ALU_out;
	assign traceA = A;
	assign traceB = B;
	assign traceRAM = RAM_out;
endmodule
