`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/24/2026 08:21:48 PM
// Design Name: 
// Module Name: fifo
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


module fifo(
    //write
    input write_clk,
    input write_enable,
    input write_reset,
    input [7:0] block,
    input signal_to_write,
    output reg full,
    
    //read

    input clk,
    input read_enable,
    input read_reset,
    input signal_to_read,
    output reg [7:0] block_out,
    output reg empty,
    output reg full_2

    );

    (* ram_style = "block" *)
    reg [7:0] fifo [63:0];

    reg [5:0] write_ptr;

    reg end_write;


    always @(posedge write_clk)begin
        if(write_reset)begin
            write_ptr<=6'b0;
            full<=1'b0;
            end_write<=1'b0;
        end else begin
        
        if(write_enable && signal_to_write) begin
            fifo[write_ptr]<=block;
        
            write_ptr<=write_ptr+1'b1;
            if(write_ptr==6'd63)begin
                end_write<=1'b1;
            end
                
            
            
        end
/*
        if((write_ptr==6'd63 )&& end_write)begin
          full<=1'b1;
        end
*/
            if(end_write)begin
                full<=1'b1;
            end
         
        end
    end
    reg [5:0]read_ptr;
    reg full_1;
    reg empty_tmp;
    


    always @(posedge clk)begin
        if(read_reset)begin
            read_ptr<=6'b0;
            empty_tmp<=1'b0;
        end else if(read_enable)begin
            block_out<=fifo[read_ptr];

            if(signal_to_read)begin
               read_ptr<=read_ptr+1'b1;
            end
        end

        if(read_ptr==6'd63)begin
            empty_tmp<=1'b1;
        end

        full_1<=full;
        full_2<=full_1;
        empty<=empty_tmp;
    end


endmodule
