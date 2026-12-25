`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 13:20:05
// Design Name: 
// Module Name: tb_riscv_processor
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

module tb_riscv_processor;

reg clk;
    reg reset;

    wire [31:0] pc;

integer i;
    integer errors;

riscv_processor dut (
        .clk(clk),
        .reset(reset),
        .pc(pc)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    task check;
        input [31:0] actual;
        input [31:0] expected;
        input [127:0] name;

begin
            if (actual === expected)
                $display("PASS: %s = %0d",
                         name, actual);
            else begin
                $display("FAIL: %s = %0d, Expected = %0d",
                         name, actual, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin

reset = 1;
        errors = 0;


        for (i = 0; i<64; i = i + 1)
            dut.instr_mem[i] = 32'h00000013;


        dut.instr_mem[0] = 32'h00A00093;


        dut.instr_mem[1] = 32'h00500113;


        dut.instr_mem[2] = 32'h002081B3;


        dut.instr_mem[3] = 32'h40208233;

        dut.instr_mem[4] = 32'h0020F2B3;

        dut.instr_mem[5] = 32'h0020E333;

        dut.instr_mem[6] = 32'h00302023;

        dut.instr_mem[7] = 32'h00002383;

        dut.instr_mem[8] = 32'h00718463;

        dut.instr_mem[9] = 32'h06300413;

        dut.instr_mem[10] = 32'h01400493;

        #20;
        reset = 0;

        repeat (10) @(negedge clk);


        check(dut.registers[0],  0, "x0");
        check(dut.registers[1], 10, "x1");
        check(dut.registers[2],  5, "x2");
        check(dut.registers[3], 15, "ADD");
        check(dut.registers[4],  5, "SUB");
        check(dut.registers[5],  0, "AND");
        check(dut.registers[6], 15, "OR");
        check(dut.data_mem[0],  15, "SW");
        check(dut.registers[7], 15, "LW");
        check(dut.registers[8],  0, "BEQ");
        check(dut.registers[9], 20, "x9");

if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TOTAL ERRORS = %0d", errors);

        $finish;

    end

endmodule
