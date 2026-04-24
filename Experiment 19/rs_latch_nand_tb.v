/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 19: RS Latch using NAND gates
 */

module rs_latch_nand_tb();
    reg s, r;
    wire q, qn;

    rs_latch_nand uut (
        .s(s),
        .r(r),
        .q(q),
        .qn(qn)
    );

    initial begin
        $display("S  R | Q  QN | State");
        $display("-----|-------|-------");

        s = 0; r = 1; #10;
        $display("%b  %b | %b  %b  | Set", s, r, q, qn);

        s = 1; r = 1; #10;
        $display("%b  %b | %b  %b  | Hold", s, r, q, qn);

        s = 1; r = 0; #10;
        $display("%b  %b | %b  %b  | Reset", s, r, q, qn);

        s = 1; r = 1; #10;
        $display("%b  %b | %b  %b  | Hold", s, r, q, qn);

        s = 0; r = 0; #10;
        $display("%b  %b | %b  %b  | Invalid", s, r, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("rs_latch_nand.vcd");
        $dumpvars(0, rs_latch_nand_tb);
    end
endmodule