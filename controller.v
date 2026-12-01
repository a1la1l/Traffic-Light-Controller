//implementation method 1 for traffic light controller
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/15/2026 06:29:39 PM
// Design Name: 
// Module Name: controller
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


module controller(
    input clk,
    input rst,
    output reg [4:0] sec,
    output reg [1:0] state
    );
    
    
    always @(posedge clk) begin
        if(rst) begin
            sec<=5'd0;
            state<=2'd0;
        end else begin
            sec <= sec + 1'b1;
            if (sec==5'd10) begin
                state<=2'd1;
            end else if (sec==5'd13) begin
                state<=2'd2;
            end else if (sec>=5'd23) begin
                sec<=5'd1;
                state<=2'd0;
            end
        end
    end
endmodule
