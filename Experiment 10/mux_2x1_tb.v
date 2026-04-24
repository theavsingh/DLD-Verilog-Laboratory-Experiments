/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 10: Multiplexer (2*1)
 */
 
module mux_2x1_tb();
    reg a, b, s;
    wire out;

    mux_2x1 uut (
        .a(a), 
        .b(b), 
        .s(s), 
        .out(out)
    );

    initial begin
        $display("S A B | Out");
        $display("------|----");

        a = 0; b = 1; s = 0; #10; $display("%b %b %b |  %b", s, a, b, out);
        a = 0; b = 1; s = 1; #10; $display("%b %b %b |  %b", s, a, b, out);
        a = 1; b = 0; s = 0; #10; $display("%b %b %b |  %b", s, a, b, out);
        a = 1; b = 0; s = 1; #10; $display("%b %b %b |  %b", s, a, b, out);

        $finish;
    end

    initial begin
        $dumpfile("mux_2x1.vcd");
        $dumpvars(0, mux_2x1_tb);
    end
endmodule