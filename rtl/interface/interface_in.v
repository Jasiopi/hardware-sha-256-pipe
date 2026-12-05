`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/24/2026 08:10:50 PM
// Design Name: 
// Module Name: interface_in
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


module interfaces_in(
    input reset,
    
    
    input read_en,
    input rasberry_pi_clk,
    input message,


    output wire signal_in_interface,

    output wire [7:0] block_out

);

reg [2:0] count;
reg led_reg;
reg [7:0] block;

assign signal_in_interface=led_reg;
assign block_out=block;


always @(posedge rasberry_pi_clk or posedge reset) begin
    if(reset)begin
        count<=3'b0;
        block<=8'b0;
        led_reg<=1'b0;
    end else begin
    
        if(read_en) begin
            block<={block[6:0],message};
            
        if(count==3'd7)begin
            led_reg<=1'b1;
            count<=3'b0;
        end else begin
            count<=count+1'b1;
            led_reg<=1'b0;
        end
        end
    end
    
    
end


//zrobić interface rasberry pi do FPGA

endmodule
