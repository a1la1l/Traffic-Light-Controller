`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/15/2026 11:45:18 AM
// Design Name: 
// Module Name: testbench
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


module testbench();
    reg tbclk;
    reg tbrst;
    reg [5:0] tbredtime;
    reg [5:0] tbyellowtime;
    reg [5:0] tbgreentime;
    wire [4:0] tbsec;
    wire [1:0] tbstate;
    //controller tb_controller(
    //    .clk(tbclk),
    //    .rst(tbrst),
    //    .sec(tbsec),
    //    .state(tbstate)
    //);
    
    controller2 tb_controller2(
        .clk(tbclk),
        .rst(tbrst),
        .redtime(tbredtime),
        .yellowtime(tbyellowtime),
        .greentime(tbgreentime),
        .sec(tbsec),
        .state(tbstate)
        
    );
    always #5 tbclk = ~tbclk;
    initial begin
        // Initialize inputs to avoid 'X' (unknown) states
        tbclk  = 0;
        tbrst  = 1;
        tbredtime = 6'd0;
        tbyellowtime = 6'd0;
        tbgreentime = 6'd0;

        // Hold reset active for 20 nanoseconds
        #20;
        tbrst = 0; // Release reset
        tbredtime = 6'd10;
        tbyellowtime = 6'd3;
        tbgreentime = 6'd10;
        // Wait for system initialization
        #500;

        // Stop the simulation
        $finish;
    end
endmodule
