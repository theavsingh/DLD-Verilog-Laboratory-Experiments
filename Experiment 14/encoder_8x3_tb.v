/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 14: Encoder (8*3)
 */

module encoder_8x3_tb();
    reg [7:0] in;
    wire [2:0] out;

    encoder_8x3 uut (
        .in(in),
        .out(out)
    );

    initial begin
        $display("Input (76543210) | Output");
        $display("--------------------------");
        
        in = 8'b00000001; #10; $display("%b | %b", in, out);
        in = 8'b00000010; #10; $display("%b | %b", in, out);
        in = 8'b00000100; #10; $display("%b | %b", in, out);
        in = 8'b00001000; #10; $display("%b | %b", in, out);
        in = 8'b00010000; #10; $display("%b | %b", in, out);
        in = 8'b00100000; #10; $display("%b | %b", in, out);
        in = 8'b01000000; #10; $display("%b | %b", in, out);
        in = 8'b10000000; #10; $display("%b | %b", in, out);

        $finish;
    end

    initial begin
        $dumpfile("encoder_8x3.vcd");
        $dumpvars(0, encoder_8x3_tb);
    end
endmodule