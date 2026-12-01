//implementation method 2 for the traffic light controller
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/17/2026 11:49:16 AM
// Design Name: 
// Module Name: controller2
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


module controller2(
    input clk,
    input rst,
    input [5:0] redtime,
    input [5:0] yellowtime,
    input [5:0] greentime,
    output reg [5:0] sec,
    output reg [1:0] state
    );
    
    
    always @(posedge clk) begin
        if(rst) begin
            sec<=6'd0;
            state<=2'd0;//start red
        end else begin
            sec <= sec + 1'b1;
           
            case (state)
                2'd0: if (sec >= redtime    - 1) begin 
                    state <= 2'd1; 
                end
                2'd1: if (sec >= greentime+redtime  - 1) begin 
                    state <= 2'd2; 
                end
                2'd2: if (sec >= yellowtime+greentime+redtime - 1) begin  
                    state <= 2'd0; 
                    sec <= 6'd0;
                end
                default: begin 
                    sec <= 6'd0; 
                    state <= 2'd0; 
                end
            endcase
            
            
        end
    end
endmodule
