/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 15: Priority Encoder
 */

module priority_encoder(in, out);
    input [3:0] in;
    output [1:0] out;

    assign out[1] = in[2] | in[3];
    assign out[0] = in[3] | ((~in[2]) & in[1]);

endmodule