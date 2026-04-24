/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 17 (ii): Odd Parity Generator
 */

module parity_gen_odd(data_in, parity_bit);
    input [3:0] data_in;
    output parity_bit;

    assign parity_bit = ~(data_in[3] ^ data_in[2] ^ data_in[1] ^ data_in[0]);

endmodule