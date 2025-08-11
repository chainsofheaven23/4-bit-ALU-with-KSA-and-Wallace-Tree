`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.03.2025 22:59:17
// Design Name: 
// Module Name: kogge_stone_wallace_multiplier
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


// Kogge-Stone Wallace Tree Multiplier
module kogge_stone_wallace_multiplier #(parameter N = 64) (
    input [N-1:0] A, B,
    output [2*N-1:0] Product
);

    wire [N-1:0] partial_products[N-1:0];
    wire [2*N-1:0] sum[N-2:0], carry[N-2:0];

    // Generate Partial Products
    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin
            assign partial_products[i] = A & {N{B[i]}};
        end
    endgenerate

    // Wallace Tree Reduction
    generate
        for (i = 0; i < N-1; i = i + 1) begin
            kogge_stone_adder #(2*N) wallace_adder (
                .A({sum[i][2*N-2:0], partial_products[i+1][N-1]}),
                .B({carry[i][2*N-2:0], 1'b0}),
                .Cin(1'b0),
                .Sum(sum[i+1])
            );
        end
    endgenerate

    // Final Addition
    kogge_stone_adder #(2*N) final_adder (
        .A(sum[N-2]),
        .B({carry[N-2][2*N-2:0], 1'b0}),
        .Cin(1'b0),
        .Sum(Product)
    );

endmodule