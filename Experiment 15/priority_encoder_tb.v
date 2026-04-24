/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 15: Priority Encoder
 */

module priority_encoder_tb();
    reg [3:0] in;
    wire [1:0] out;

    priority_encoder uut (
        .in(in),
        .out(out)
    );

    initial begin
        $display("Input (3210) | Output");
        $display("-------------|-------");

        in = 4'b0000; #10; $display("%b         | %b", in, out);
        in = 4'b0001; #10; $display("%b         | %b", in, out);
        in = 4'b0010; #10; $display("%b         | %b", in, out);
        in = 4'b0100; #10; $display("%b         | %b", in, out);
        in = 4'b1000; #10; $display("%b         | %b", in, out);
        in = 4'b1001; #10; $display("%b         | %b (Priority 3)", in, out);
        in = 4'b0110; #10; $display("%b         | %b (Priority 2)", in, out);
        in = 4'b0011; #10; $display("%b         | %b (Priority 1)", in, out);

        $finish;
    end

    initial begin
        $dumpfile("priority_encoder.vcd");
        $dumpvars(0, priority_encoder_tb);
    end
endmodule