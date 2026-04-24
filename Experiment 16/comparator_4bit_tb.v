/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 16: 4-Bit Magnitude Comparator
 */

module comparator_4bit_tb();
    reg [3:0] a, b;
    wire greater, lesser, equal;

    // Instantiate the Unit Under Test (UUT)
    comparator_4bit uut (
        .a(a),
        .b(b),
        .greater(greater),
        .lesser(lesser),
        .equal(equal)
    );

    initial begin
        $display(" A  |  B  | G L E");
        $display("----|-----|------");

        a = 4'b1010; b = 4'b1010; #10;
        $display("%b | %b | %b %b %b (Equal)", a, b, greater, lesser, equal);

        a = 4'b1111; b = 4'b1000; #10;
        $display("%b | %b | %b %b %b (A > B)", a, b, greater, lesser, equal);

        a = 4'b0011; b = 4'b0111; #10;
        $display("%b | %b | %b %b %b (A < B)", a, b, greater, lesser, equal);

        a = 4'b0000; b = 4'b0000; #10;
        $display("%b | %b | %b %b %b (Both Zero)", a, b, greater, lesser, equal);

        a = 4'b1111; b = 4'b0000; #10;
        $display("%b | %b | %b %b %b (Max vs Min)", a, b, greater, lesser, equal);

        $finish;
    end

    initial begin
        $dumpfile("comparator_4bit.vcd");
        $dumpvars(0, comparator_4bit_tb);
    end
endmodule