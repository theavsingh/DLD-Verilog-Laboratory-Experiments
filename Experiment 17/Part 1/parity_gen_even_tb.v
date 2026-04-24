/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 17 (i): Even Parity Generator
 */

module parity_gen_even_tb();
    reg [3:0] data_in;
    wire parity_bit;

    parity_gen_even uut (
        .data_in(data_in),
        .parity_bit(parity_bit)
    );

    initial begin
        $display("Data_In | Parity_Bit | Total 1s");
        $display("--------|------------|---------");

        data_in = 4'b0000; #10;
        $display("%b    |     %b      | Even", data_in, parity_bit);

        data_in = 4'b0001; #10;
        $display("%b    |     %b      | Even", data_in, parity_bit);

        data_in = 4'b1011; #10;
        $display("%b    |     %b      | Even", data_in, parity_bit);

        data_in = 4'b1100; #10;
        $display("%b    |     %b      | Even", data_in, parity_bit);

        $finish;
    end

    initial begin
        $dumpfile("parity_gen_even.vcd");
        $dumpvars(0, parity_gen_even_tb);
    end
endmodule