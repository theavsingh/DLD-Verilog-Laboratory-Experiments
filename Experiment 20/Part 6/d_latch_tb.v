/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 20 (vi): D Latch
 */

module d_latch_tb();
    reg d, en, rst;
    wire q, qn;

    d_latch uut (
        .d(d),
        .en(en),
        .rst(rst),
        .q(q),
        .qn(qn)
    );

    initial begin
        rst = 1; d = 0; en = 0;
        
        #10 rst = 0;

        $display("Rst En D | Q Qn | State");
        $display("---------|------|-------");

        en = 1; d = 1; #10;
        $display(" %b   %b  %b | %b %b  | Transparent (1)", rst, en, d, q, qn);

        en = 1; d = 0; #10;
        $display(" %b   %b  %b | %b %b  | Transparent (0)", rst, en, d, q, qn);

        en = 0; d = 1; #10;
        $display(" %b   %b  %b | %b %b  | Latched (Holds 0)", rst, en, d, q, qn);

        en = 1; #10;
        $display(" %b   %b  %b | %b %b  | Captured 1", rst, en, d, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("d_latch.vcd");
        $dumpvars(0, d_latch_tb);
    end
endmodule