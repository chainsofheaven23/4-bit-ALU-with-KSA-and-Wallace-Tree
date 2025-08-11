`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.03.2025 22:55:25
// Design Name: 
// Module Name: alu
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
module kogge_stone_alu #(parameter N = 64) (
    input [N-1:0] A, B,
    input [3:0] ALU_Sel, // 4-bit control for operations
    output reg [2*N-1:0] ALU_Out
);

    wire [2*N-1:0] MultOut;
    wire [N-1:0] AddOut, ShiftLeftOut, ShiftRightOut, AndOut, OrOut, XorOut, NotOut;

    // Instantiate Kogge-Stone Wallace Tree Multiplier
    kogge_stone_wallace_multiplier #(N) multiplier_inst (
        .A(A), .B(B), .Product(MultOut)
    );

    // Instantiate Kogge-Stone Adder
    kogge_stone_adder #(N) adder_inst (
        .A(A), .B(B), .Cin(1'b0), .Sum(AddOut)
    );

    // Barrel Shifters for Left and Right Shifts
    barrel_shifter_left #(N) left_shifter_inst (
        .Data(A), .ShiftAmount(B[5:0]), .ShiftOut(ShiftLeftOut)
    );

    barrel_shifter_right #(N) right_shifter_inst (
        .Data(A), .ShiftAmount(B[5:0]), .ShiftOut(ShiftRightOut)
    );

    // Basic Logic Operations
    assign AndOut = A & B;
    assign OrOut = A | B;
    assign XorOut = A ^ B;
    assign NotOut = ~A;

    // ALU Control
    always @(*) begin
        case (ALU_Sel)
            4'b0000: ALU_Out = { {N{1'b0}}, AddOut };       // Addition
            4'b0001: ALU_Out = MultOut;                      // Multiplication
            4'b0010: ALU_Out = { {N{1'b0}}, AndOut };        // AND
            4'b0011: ALU_Out = { {N{1'b0}}, OrOut };         // OR
            4'b0100: ALU_Out = { {N{1'b0}}, XorOut };        // XOR
            4'b0101: ALU_Out = { {N{1'b0}}, NotOut };        // NOT
            4'b0110: ALU_Out = { {N{1'b0}}, ShiftLeftOut };  // Left Shift
            4'b0111: ALU_Out = { {N{1'b0}}, ShiftRightOut }; // Right Shift
            default: ALU_Out = {2*N{1'b0}};                  // Default to 0
        endcase
    end

endmodule
