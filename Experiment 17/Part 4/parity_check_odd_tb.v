/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 17 (iv): Odd Parity Checker
 */

module parity_check_odd_tb();
    reg [3:0] in;
    reg p;
    wire error;

    parity_check_odd uut (
        .in(in),
        .p(p),
        .error(error)
    );

    initial begin
        $display("Data_In | Parity_In | Error | Result");
        $display("--------|-----------|-------|-------");

        in = 4'b0101; p = 1'b1; #10;
        $display("%b    |     %b     |   %b   | Valid", in, p, error);

        in = 4'b0101; p = 1'b0; #10;
        $display("%b    |     %b     |   %b   | Error", in, p, error);

        in = 4'b0111; p = 1'b0; #10;
        $display("%b    |     %b     |   %b   | Valid", in, p, error);

        in = 4'b1101; p = 1'b1; #10;
        $display("%b    |     %b     |   %b   | Error", in, p, error);

        $finish;
    end

    initial begin
        $dumpfile("parity_check_odd.vcd");
        $dumpvars(0, parity_check_odd_tb);
    end
endmodule