`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.03.2025 22:57:51
// Design Name: 
// Module Name: kogge_stone_adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


// Kogge-Stone Adder
module kogge_stone_adder #(parameter N = 64) (
    input [N-1:0] A, B,
    input Cin,
    output [N-1:0] Sum
);
    wire [N-1:0] G, P, C;

    assign G = A & B; // Generate
    assign P = A ^ B; // Propagate

    // Carry Calculation
    assign C[0] = Cin;
    genvar i;
    generate
        for (i = 1; i < N; i = i + 1) begin
            assign C[i] = G[i-1] | (P[i-1] & C[i-1]);
        end
    endgenerate

    // Sum Calculation
    assign Sum = P ^ C;

endmodule
