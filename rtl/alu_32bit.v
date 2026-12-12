`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 15:51:59
// Design Name: 
// Module Name: alu_32bit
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



module alu_32bit(
    input [31:0] A,
    input [31:0] B,
    input [3:0] opcode,

    output reg [31:0] result,
    output reg carry,
    output reg overflow,
    output zero,
    output negative
);

    reg [32:0] temp;

    always @(*) begin

        result = 32'b0;
        carry = 1'b0;
        overflow = 1'b0;
        temp = 33'b0;

        case(opcode)

            // Addition
            4'b0000: begin
                temp = {1'b0, A} + {1'b0, B};
                result = temp[31:0];
                carry = temp[32];

                overflow = (A[31] == B[31]) &&
                           (result[31] != A[31]);
            end

            // Subtraction
            4'b0001: begin
                result = A - B;

                // Carry = 1 means no borrow
                carry = (A >= B);

                overflow = (A[31] != B[31]) &&
                           (result[31] != A[31]);
            end

            // AND
            4'b0010: result = A & B;

            // OR
            4'b0011: result = A | B;

            // XOR
            4'b0100: result = A ^ B;

            // NOT
            4'b0101: result = ~A;

            // Logical left shift
            4'b0110: result = A << B[4:0];

            // Logical right shift
            4'b0111: result = A >> B[4:0];

            // Arithmetic right shift
            4'b1000: result = $signed(A) >>> B[4:0];

            // Signed set less than
            4'b1001: result =
                     ($signed(A) < $signed(B)) ?
                     32'd1 : 32'd0;

            default: result = 32'b0;

        endcase
    end

    assign zero = (result == 32'b0);
    assign negative = result[31];

endmodule

