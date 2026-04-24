/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 17 (iii): Even Parity Checker
 */

module parity_check_even(data_in, parity_in, error);
    input [3:0] data_in;
    input parity_in;
    output error;

    assign error = data_in[3] ^ data_in[2] ^ data_in[1] ^ data_in[0] ^ parity_in;

endmodule