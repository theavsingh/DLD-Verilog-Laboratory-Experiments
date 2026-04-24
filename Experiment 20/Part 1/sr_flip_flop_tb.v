/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 20 (i): SR Flip-Flop
 */

module sr_flip_flop_tb();
    reg s, r, clk, rst;
    wire q, qn;

    sr_flip_flop uut (
        .s(s),
        .r(r),
        .clk(clk),
        .rst(rst),
        .q(q),
        .qn(qn)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; s = 0; r = 0;
        
        #10 rst = 0;

        $display("Rst S R | Q Qn | State");
        $display("--------|------|-------");

        s = 1; r = 0; #10;
        $display(" %b  %b %b | %b %b  | Set", rst, s, r, q, qn);

        s = 0; r = 0; #10;
        $display(" %b  %b %b | %b %b  | Hold", rst, s, r, q, qn);

        s = 0; r = 1; #10;
        $display(" %b  %b %b | %b %b  | Reset", rst, s, r, q, qn);

        s = 1; r = 1; #10;
        $display(" %b  %b %b | %b %b  | Invalid", rst, s, r, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("sr_flip_flop.vcd");
        $dumpvars(0, sr_flip_flop_tb);
    end
endmodule