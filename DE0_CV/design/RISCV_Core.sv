`include "defines.sv"
`timescale 1ns/1ps

module RISCV_Core
(
	input logic clk, rst,
	output [31:0] regs_31
);
	logic rst_or_flush_IFID_, rst_or_flush_IDEX_, flush_IFID_, flush_IDEX_, 
			flush_IFID_r, flush_IDEX_r, flush, sel_jump_r, sel_alu_a_r, 
			sel_jump_, sel_alu_a_;

	logic	[1:0] sel_alu_b_r, sel_alu_b_;
	logic [4:0] addr_rd_r;
	logic [31:0] rs1_value_r, rs2_value_r, rs1_value, 
					 rs2_value, rd_value_, imm_r;
						
	logic [31:0] pc, pc_r, pc_rr, pc_next, jump_addr_;
	logic [31:0] inst_, inst_r;
	logic [6:0] opcode_;
	logic [4:0] addr_rd_;
	logic [2:0] funct3_, funct3_r;
	logic [4:0] addr_rs1_;
	logic [4:0] addr_rs2_;
	logic [6:0] funct7_;
	logic [31:0] imm_;
	logic [31:0] alu_b_, alu_a_; 
	logic [31:0] base_addr_;
	logic [31:0] j_addr_;
	logic [31:0] alu_out, read_data;
	logic [31:0] mul_out, div_out;
	logic [31:0] rs1_value_, rs2_value_;
	
	logic write_regf_en_, write_regf_en_r, rst_pc_, sel_pc_r, sel_pc_;
	logic write_read_, write_read_r;
	logic [1:0] sel_rd_value_, sel_rd_value_r;
	logic [3:0] op_, op_r;
	logic sel_rs1_value_, sel_rs2_value_;
	
	logic BEQ_FLAG;
	logic BNE_FLAG;
	logic BLT_FLAG;
	logic BGE_FLAG;
	logic BLTU_FLAG;
	logic BGEU_FLAG;
	
	assign BEQ_FLAG  = (rs1_value_ == rs2_value_);
	assign BNE_FLAG  = (rs1_value_ != rs2_value_);
	assign BLT_FLAG  = ($signed(rs1_value_) < $signed(rs2_value_));
	assign BGE_FLAG  = ($signed(rs1_value_) >= $signed(rs2_value_));
	assign BLTU_FLAG = (rs1_value_ < rs2_value_);
	assign BGEU_FLAG = (rs1_value_ >= rs2_value_);
//	clean IFID
	
	assign rst_or_flush_IFID_ = rst | flush_IFID_r;
	always_ff @(posedge clk)
	begin
		if(rst_or_flush_IFID_)
		begin
			inst_r <= `I_NOP;
			pc_r 	 <= 0;
		end
		else
			inst_r <= inst_;
			pc_r 	 <= pc;
	end

//	clean IDEX
	assign rst_or_flush_IDEX_ = rst | flush_IDEX_r;
	always_ff @(posedge clk)
	begin
		if(rst_or_flush_IDEX_)
		begin
			addr_rd_r 		 <= 0;
			imm_r 			 <= 0;
			rs1_value_r 	 <= 0;
			rs2_value_r 	 <= 0;
			op_r				 <= 0;
			sel_alu_b_r 	 <= 0;
			sel_alu_a_r 	 <= 0;
			sel_jump_r		 <= 0;
			write_regf_en_r <= 0;
			pc_rr				 <= 0;
			sel_pc_r			 <= 0;
			flush_IDEX_r	 <= 0;
			flush_IFID_r	 <= 0;
			write_read_r	 <= 0;
			funct3_r			 <= 0;
			sel_rd_value_r	 <= 0;
		end
		else
		begin
			addr_rd_r 		 <= addr_rd_;	
			imm_r 			 <= imm_;
			rs1_value_r 	 <= rs1_value_;
			rs2_value_r 	 <= rs2_value_;
			op_r				 <= op_;
			sel_alu_b_r 	 <= sel_alu_b_;
			sel_alu_a_r 	 <= sel_alu_a_;
			sel_jump_r		 <= sel_jump_;			
			write_regf_en_r <= write_regf_en_;
			pc_rr				 <= pc_r;
			sel_pc_r			 <= sel_pc_;
			flush_IDEX_r	 <= flush_IDEX_;
			flush_IFID_r	 <= flush_IFID_;
			write_read_r	 <= write_read_;
			funct3_r			 <= funct3_;
			sel_rd_value_r	 <= sel_rd_value_;
		end
	end

//	Reg
	Reg_file u_Reg_file
	(
		.clk					(clk),
		.rst					(rst), 
		.write_regf_en		(write_regf_en_r),
		.addr_rd				(addr_rd_r), 
		.addr_rs1			(addr_rs1_), 
		.addr_rs2			(addr_rs2_),
		.rd_value			(rd_value_), 
		
		.rs1_value			(rs1_value), 
		.rs2_value			(rs2_value),
		.regs_31				(regs_31)
		
	);
	
//	Program_Rom
	Program_Rom u_Program_Rom
	(
		.Rom_addr(pc),
		.Rom_data(inst_)
	);
	 
//	Decoder
	Inst_Dec u_INST_DEC
	(
		.inst_r 		(inst_r 		),
		
		.opcode_ 	(opcode_ 	),
		.addr_rd_ 	(addr_rd_ 	),
		.funct3_ 	(funct3_ 	),
		.addr_rs1_	(addr_rs1_	),
		.addr_rs2_ 	(addr_rs2_ 	),
		.funct7_ 	(funct7_ 	),
		.imm_			(imm_			)
	);
	
//	ALU
	ALU u_ALU
	(
		.op		(op_r),
		.alu_a	(alu_a_),
		.alu_b	(alu_b_),
		
		.alu_out	(alu_out)
	);
	
//	LSU	
	LSU u_LSU
	(
	.clk			(clk),
	.write_read	(write_read_r),
	.funct3		(funct3_r),
	.write_data	(rs2_value_r),
	.ram_addr	(alu_out),

	.read_data	(read_data)
	);
	
//	MUL
	MUL u_MUL
	(
	 .funct3			(funct3_r),
	 .rs1_value		(rs1_value_r),
	 .rs2_value		(rs2_value_r),
	 
	 .mul_out		(mul_out)
	);

//	DIV
	DIV u_DIV
	(
	 .funct3			(funct3_r),
	 .rs1_value		(rs1_value_r),
	 .rs2_value		(rs2_value_r),
	 
	 .div_out		(div_out)
	);	

	assign sel_rs1_value_ = write_regf_en_r & (addr_rd_r == addr_rs1_);
	assign sel_rs2_value_ = write_regf_en_r & (addr_rd_r == addr_rs2_);
	assign rs1_value_ = sel_rs1_value_ ? rd_value_ : rs1_value;
	assign rs2_value_ = sel_rs2_value_ ? rd_value_ : rs2_value;
	always_comb
	begin
		unique case(sel_alu_b_r)
			0: alu_b_ = imm_r;
			1: alu_b_ = rs2_value_r;
			2: alu_b_ = 4;
		endcase
	end

	always_comb
	begin
		unique case(sel_rd_value_r)
			0:	rd_value_ = alu_out;
			1: rd_value_ = read_data;
			2: rd_value_ = mul_out;
			3: rd_value_ = div_out;
		endcase
	end

		assign alu_a_ = sel_alu_a_r ? pc_rr : rs1_value_r;
		assign base_addr_ = sel_jump_r ? pc_rr : rs1_value_r;
		assign j_addr_ = base_addr_ + imm_r;
		assign jump_addr_ = {j_addr_[31:1], (j_addr_[0] & sel_jump_r)};
		assign pc_next = sel_pc_r ? jump_addr_ : pc + 4;
		
	always_ff @(posedge clk)
	begin
		if(rst || rst_pc_)
			pc <= 32'd0;
		else
			pc <= pc_next;
	end
		
		typedef enum {S0, S1, S2, S3} FSM_STATE;
		FSM_STATE ps, ns;
		
	always_ff @(posedge clk)
	begin
		if(rst)
			ps <= #1 S0;
		else
			ps <= #1 ns;
	end
		
	always_comb
	begin
		op_ 				= 0;
		rst_pc_			= 0;
		flush_IFID_		= 0;
		flush_IDEX_		= 0;
		write_regf_en_	= 0;
		sel_alu_a_ 		= 0;
		sel_alu_b_ 		= 0;
		sel_jump_ 		= 1;
		sel_pc_			= 0;
		sel_rd_value_	= 0;
		write_read_		= 0;
		ns 				= ps;
		unique case(ps)
			S0:
			begin
				rst_pc_= 1;
				flush_IFID_	= 1;
				flush_IDEX_	= 1;
				ns = S1;	
			end
			S1:
			begin
				rst_pc_= 1;
				flush_IFID_	= 1;
				flush_IDEX_	= 1;
				ns = S2;	
			end
			S2:
			begin
				unique case (opcode_)
					`Opcode_I :
					begin
						write_regf_en_ = 1;
						unique case(funct3_)
							`F_ADDI:
							begin
								op_ = `ALUOP_ADD;
							end
							`F_SLTI:
							begin
								op_ = `ALUOP_LT;
							end
							`F_SLTIU:
							begin
								op_ = `ALUOP_LTU;
							end
							`F_ANDI:
							begin
								op_ = `ALUOP_AND;
							end
							`F_ORI:
							begin
								op_ = `ALUOP_OR;
							end
							`F_XORI:
							begin
								op_ = `ALUOP_XOR;
							end
							`F_SLLI:
							begin
								op_ = `ALUOP_SLL;
							end
							`F_SRLI_SRAI:
							begin
								if(funct7_[5])
									op_ = `ALUOP_SRA;
								else
									op_ = `ALUOP_SRL;
							end						
							default : op_ = `ALUOP_A;
						endcase
					end
					`Opcode_R_M:
					begin
						write_regf_en_ = 1;    
						case(funct7_)
							7'b0000001:
							begin
								unique case(funct3_)
									`F_MUL:
									begin
										sel_rd_value_ = 2;
									end	
									`F_MULH:
									begin
										sel_rd_value_ = 2;
									end								
									`F_MULHSU:
									begin
										sel_rd_value_ = 2;
									end								
									`F_MULHU:
									begin
										sel_rd_value_ = 2;
									end
									`F_DIV:
									begin
										sel_rd_value_ = 3;
									end								
									`F_DIVU:
									begin
										sel_rd_value_ = 3;
									end								
									`F_REM:
									begin
										sel_rd_value_ = 3;
									end								
									`F_REMU:
									begin
										sel_rd_value_ = 3;
									end								
								endcase
							end
							default:
							begin
								sel_alu_b_ 	  = 1;
								unique case(funct3_)
									`F_ADD_SUB:
									begin
										if(funct7_[5])
											op_ = `ALUOP_SUB;
										else
											op_ = `ALUOP_ADD;
									end
									`F_SLT:
									begin
										op_ = `ALUOP_LT;
									end
									`F_SLTU:
									begin
										op_ = `ALUOP_LTU;
									end
									`F_AND:
									begin
										op_ = `ALUOP_AND;
									end
									`F_OR:
									begin
										op_ = `ALUOP_OR;
									end
									`F_XOR:
									begin
										op_ = `ALUOP_XOR;
									end
									`F_SLL:
									begin
										op_ = `ALUOP_SLL;
									end
									`F_SRL_SRA:
									begin
										if(funct7_[5])
											op_ = `ALUOP_SRA;
										else
											op_ = `ALUOP_SRL;
									end
									default : op_ = `ALUOP_A;
								endcase
							end				
						endcase
					end	
					`Opcode_B:
					begin
						unique case(funct3_)
							`F_BEQ:
							begin
								if(BEQ_FLAG)
								begin
									flush_IFID_	= 1;
									flush_IDEX_	= 1;
									sel_pc_		= 1;
								end
							end
							`F_BNE:
							begin
								if(BNE_FLAG)
								begin
									flush_IFID_	= 1;
									flush_IDEX_	= 1;
									sel_pc_		= 1;
								end
							end
							`F_BLT:
							begin
								if(BLT_FLAG)
								begin
									flush_IFID_	= 1;
									flush_IDEX_	= 1;
									sel_pc_		= 1;
								end
							end
							`F_BGE:
							begin
								if(BGE_FLAG)
								begin
									flush_IFID_	= 1;
									flush_IDEX_	= 1;
									sel_pc_		= 1;
								end
							end
							`F_BLTU:
							begin
								if(BLTU_FLAG)
								begin
									flush_IFID_	= 1;
									flush_IDEX_	= 1;
									sel_pc_		= 1;
								end
							end
							`F_BGEU:
							begin
								if(BGEU_FLAG)
								begin
									flush_IFID_	= 1;
									flush_IDEX_	= 1;
									sel_pc_		= 1;
								end
							end
							default: op_ = `ALUOP_A;
						endcase
					end
					`Opcode_JAL:
					begin
						sel_pc_ 			= 1;
						flush_IFID_ 	= 1;
						flush_IDEX_ 	= 1;
						sel_alu_a_ 		= 1;
						sel_alu_b_ 		= 2;
						sel_jump_ 		= 1;
						op_ 				= `ALUOP_ADD;
						write_regf_en_ = 1;
					end
					
					`Opcode_JALR:
					begin
						sel_pc_ 			= 1;
						flush_IFID_ 	= 1;
						flush_IDEX_ 	= 1;
						sel_alu_a_ 		= 1;
						sel_alu_b_ 		= 2;
						sel_jump_ 		= 0;
						op_ 				= `ALUOP_ADD;
						write_regf_en_ = 1;						
					end
					
					`Opcode_LUI:
					begin
						sel_alu_b_ 		= 0;
						op_ 				= `ALUOP_B;
						write_regf_en_ = 1;
					end
					
					`Opcode_AUIPC:
					begin
						sel_alu_a_ 		= 1;
						sel_alu_b_ 		= 0;
						op_ 				= `ALUOP_ADD;
						write_regf_en_ = 1;
					end
					
					`Opcode_L:
					begin
						unique case(funct3_)
							`F_LB:
							begin
								sel_rd_value_ 	= 1;
								write_regf_en_ = 1;
								op_ 				= `ALUOP_ADD;
							end
							`F_LH:
							begin
								sel_rd_value_ 	= 1;
								write_regf_en_ = 1;
								op_ 				= `ALUOP_ADD;							
							end
							`F_LW:
							begin
								sel_rd_value_ 	= 1;
								write_regf_en_ = 1;
								op_ 				= `ALUOP_ADD;							
							end						
							`F_LBU:
							begin
								sel_rd_value_ 	= 1;
								write_regf_en_ = 1;
								op_ 				= `ALUOP_ADD;							
							end
							`F_LHU:
							begin
								sel_rd_value_ 	= 1;
								write_regf_en_ = 1;
								op_ 				= `ALUOP_ADD;							
							end						
						endcase
					end
					`Opcode_S:
					begin
						unique case(funct3_)
							`F_SB:
							begin
								op_ 			= `ALUOP_ADD;
								write_read_	= 1;						
							end					
							`F_SH:
							begin
								op_ 			= `ALUOP_ADD;
								write_read_	= 1;
							end
							`F_SW:
							begin
								op_ 			= `ALUOP_ADD;
								write_read_	= 1;						
							end
						endcase
					end
				endcase
				ns = S2;
			end
		endcase
	end	
		
endmodule
