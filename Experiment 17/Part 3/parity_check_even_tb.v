/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 17 (iii): Even Parity Checker
 */

module parity_check_even_tb();
    reg [3:0] data_in;
    reg parity_in;
    wire error;

    parity_check_even uut (
        .data_in(data_in),
        .parity_in(parity_in),
        .error(error)
    );

    initial begin
        $display("Data_In | Parity_In | Error | Result");
        $display("--------|-----------|-------|-------");

        data_in = 4'b0000; parity_in = 0; #10;
        $display("%b    |     %b     |   %b   | Valid", data_in, parity_in, error);

        data_in = 4'b0001; parity_in = 1; #10;
        $display("%b    |     %b     |   %b   | Valid", data_in, parity_in, error);

        data_in = 4'b1011; parity_in = 0; #10;
        $display("%b    |     %b     |   %b   | Error", data_in, parity_in, error);

        data_in = 4'b1100; parity_in = 1; #10;
        $display("%b    |     %b     |   %b   | Error", data_in, parity_in, error);

        $finish;
    end

    initial begin
        $dumpfile("parity_check_even.vcd");
        $dumpvars(0, parity_check_even_tb);
    end
endmodule