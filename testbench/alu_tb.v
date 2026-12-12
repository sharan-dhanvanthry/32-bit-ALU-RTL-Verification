`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 15:53:48
// Design Name: 
// Module Name: alu_tb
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

module alu_tb;

    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] opcode;

    wire [31:0] result;
    wire carry, overflow, zero, negative;

    alu_32bit dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    initial begin

        $monitor("Time=%0t A=%h B=%h OP=%b Result=%h C=%b V=%b Z=%b N=%b",
                 $time, A, B, opcode, result,
                 carry, overflow, zero, negative);

        // Addition
        A = 25; B = 10; opcode = 4'b0000;
        #10;

        // Subtraction
        opcode = 4'b0001;
        #10;

        // AND
        opcode = 4'b0010;
        #10;

        // OR
        opcode = 4'b0011;
        #10;

        // XOR
        opcode = 4'b0100;
        #10;

        // NOT
        opcode = 4'b0101;
        #10;

        // Left shift
        A = 8; B = 2; opcode = 4'b0110;
        #10;

        // Right shift
        opcode = 4'b0111;
        #10;

        // Arithmetic right shift
        A = -16; B = 2; opcode = 4'b1000;
        #10;

        // Signed comparison
        A = 5; B = 10; opcode = 4'b1001;
        #10;

        // Carry test
        A = 32'hFFFFFFFF;
        B = 1;
        opcode = 4'b0000;
        #10;

        // Signed overflow test
        A = 32'h7FFFFFFF;
        B = 1;
        #10;

        // Zero flag test
        A = 10; B = 10; opcode = 4'b0001;
        #10;

        $finish;

    end

endmodule

