`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 13:15:19
// Design Name: 
// Module Name: riscv_processor
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module riscv_processor (
    input clk,
    input reset,
    output reg [31:0] pc
);

    reg [31:0] registers [0:31];
    reg [31:0] instr_mem [0:63];
    reg [31:0] data_mem [0:63];

    wire [31:0] instruction;

    wire [6:0] opcode;
    wire [4:0] rd, rs1, rs2;
    wire [2:0] funct3;
    wire [6:0] funct7;

    wire [31:0] imm_i, imm_s, imm_b;
    wire [31:0] address_i, address_s;

    integer i;

    
    assign instruction = instr_mem[pc[7:2]];

   
    assign opcode = instruction[6:0];
    assign rd     = instruction[11:7];
    assign funct3 = instruction[14:12];
    assign rs1    = instruction[19:15];
    assign rs2    = instruction[24:20];
    assign funct7 = instruction[31:25];

   
    assign imm_i = {{20{instruction[31]}},
                    instruction[31:20]};

    assign imm_s = {{20{instruction[31]}},
                    instruction[31:25],
                    instruction[11:7]};

    assign imm_b = {{19{instruction[31]}},
                    instruction[31],
                    instruction[7],
                    instruction[30:25],
                    instruction[11:8],
                    1'b0};

    assign address_i = registers[rs1] + imm_i;
    assign address_s = registers[rs1] + imm_s;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            pc <= 32'd0;

            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'd0;

            for (i = 0; i < 64; i = i + 1)
                data_mem[i] <= 32'd0;
        end

        else begin

           
            pc <= pc + 32'd4;

            case (opcode)

                7'b0110011: begin

                    if (rd != 0) begin
                        case (funct3)

                        
                            3'b000: begin
                                if (funct7 == 7'b0100000)
                                    registers[rd] <=
                                    registers[rs1] -
                                    registers[rs2];

                                else if (funct7 == 7'b0000000)
                                    registers[rd] <=
                                    registers[rs1] +
                                    registers[rs2];
                            end

                          
                            3'b111:
                                if (funct7 == 7'b0000000)
                                    registers[rd] <=
                                    registers[rs1] &
                                    registers[rs2];

                         
                            3'b110:
                                if (funct7 == 7'b0000000)
                                    registers[rd] <=
                                    registers[rs1] |
                                    registers[rs2];

                            default: ;
                        endcase
                    end
                end

              
                7'b0010011: begin
                    if (rd != 0 && funct3 == 3'b000)
                        registers[rd] <=
                        registers[rs1] + imm_i;
                end

            
                7'b0000011: begin
                    if (rd != 0 && funct3 == 3'b010 &&
                        address_i < 256 &&
                        address_i[1:0] == 2'b00)

                        registers[rd] <=
                        data_mem[address_i[7:2]];
                end

            
                7'b0100011: begin
                    if (funct3 == 3'b010 &&
                        address_s < 256 &&
                        address_s[1:0] == 2'b00)

                        data_mem[address_s[7:2]] <=
                        registers[rs2];
                end

               
                7'b1100011: begin
                    if (funct3 == 3'b000 &&
                        registers[rs1] == registers[rs2])

                        pc <= pc + imm_b;
                end

                default: ;

            endcase

          
            registers[0] <= 32'd0;

        end
    end

endmodule

