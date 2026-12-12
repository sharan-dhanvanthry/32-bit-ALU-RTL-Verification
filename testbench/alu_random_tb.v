`timescale 1ns / 1ps

module alu_random_tb;

    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] opcode;

    wire [31:0] result;
    wire carry, overflow, zero, negative;

    reg [31:0] exp_result;
    reg exp_carry;
    reg exp_overflow;
    reg exp_zero;
    reg exp_negative;

    reg [32:0] temp;
    reg signed [63:0] signed_a;
    reg signed [63:0] signed_b;
    reg signed [63:0] signed_res;

    integer passed;
    integer failed;
    integer i;
    integer j;

    // Device Under Test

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

    // Self-checking task

    task check_result;
        begin

            #10;

            exp_result = 0;
            exp_carry = 0;
            exp_overflow = 0;

            temp = 0;
            signed_a = $signed(A);
            signed_b = $signed(B);
            signed_res = 0;

            case (opcode)

                4'd0: begin
                    temp = {1'b0,A} + {1'b0,B};
                    exp_result = temp[31:0];
                    exp_carry = temp[32];

                    signed_res = signed_a + signed_b;

                    exp_overflow =
                        (signed_res > 64'sd2147483647) ||
                        (signed_res < -64'sd2147483648);
                end

                4'd1: begin
                    exp_result = A - B;
                    exp_carry = (A >= B);

                    signed_res = signed_a - signed_b;

                    exp_overflow =
                        (signed_res > 64'sd2147483647) ||
                        (signed_res < -64'sd2147483648);
                end

                4'd2: exp_result = A & B;

                4'd3: exp_result = A | B;

                4'd4: exp_result = A ^ B;

                4'd5: exp_result = ~A;

                4'd6: exp_result = A << B[4:0];

                4'd7: exp_result = A >> B[4:0];

                4'd8: exp_result =
                       $signed(A) >>> B[4:0];

                4'd9: exp_result =
                       (signed_a < signed_b) ?
                       32'd1 : 32'd0;

                default: exp_result = 0;

            endcase

            exp_zero = (exp_result == 0);
            exp_negative = exp_result[31];

            if ({result, carry, overflow, zero, negative}
                ===
                {exp_result, exp_carry, exp_overflow,
                 exp_zero, exp_negative}) begin

                passed = passed + 1;

            end
            else begin

                failed = failed + 1;

                $display("FAIL: OP=%d A=%h B=%h",
                         opcode, A, B);

                $display("Expected=%h Actual=%h",
                         exp_result, result);

                $display("Expected flags=%b%b%b%b",
                         exp_carry, exp_overflow,
                         exp_zero, exp_negative);

                $display("Actual flags=%b%b%b%b",
                         carry, overflow, zero, negative);

            end

        end
    endtask

    initial begin

        passed = 0;
        failed = 0;

        $display("============================");
        $display("32 BIT ALU VERIFICATION");
        $display("============================");

        // Boundary test 1: Carry

        A = 32'hFFFFFFFF;
        B = 32'h00000001;
        opcode = 4'd0;
        check_result;

        // Boundary test 2: Positive overflow

        A = 32'h7FFFFFFF;
        B = 32'h00000001;
        opcode = 4'd0;
        check_result;

        // Boundary test 3: Negative overflow

        A = 32'h80000000;
        B = 32'h00000001;
        opcode = 4'd1;
        check_result;

        // Boundary test 4: Borrow

        A = 0;
        B = 1;
        opcode = 4'd1;
        check_result;

        // Boundary test 5: Zero

        A = 0;
        B = 0;
        opcode = 4'd0;
        check_result;

        // Boundary test 6: Arithmetic shift

        A = 32'h80000000;
        B = 31;
        opcode = 4'd8;
        check_result;

        // Randomized testing

        for (i = 0; i < 10; i = i + 1) begin

            opcode = i;

            for (j = 0; j < 1000; j = j + 1) begin

                A = $urandom;
                B = $urandom;

                check_result;

            end

            $display("Opcode %0d testing completed", i);

        end

        // Final results

        $display("============================");
        $display("VERIFICATION SUMMARY");
        $display("============================");

        $display("Total Tests : %0d", passed + failed);
        $display("Passed      : %0d", passed);
        $display("Failed      : %0d", failed);

        $display("Pass Rate   : %0.2f%%",
                 100.0 * passed / (passed + failed));

        if (failed == 0)
            $display("ALL TESTS PASSED");
        else
            $display("VERIFICATION FAILED");

        $finish;

    end

endmodule