/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 12: Multiplexer (8*1) using Multiplexer (2*1)
 */

module mux_8x1_tb();
    reg [7:0] in;
    reg [2:0] sel;
    output out;

    mux_8x1 uut (in, sel, out);

    initial begin
        in = 8'b10101010;
        sel = 3'b000; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b001; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b010; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b011; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b100; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b101; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b110; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b111; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);

        in = 8'b11101000;
        sel = 3'b000; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b001; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b010; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b011; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b100; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b101; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b110; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);
        sel = 3'b111; #10; $display("%4t | %b | %b | %b", $time, in, sel, out);

        #10;
        $finish;
    end

    initial begin
        $dumpfile("mux_8x1.vcd");
        $dumpvars(0, mux_8x1_tb);
    end
endmodule