`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/25/2026 06:24:55 PM
// Design Name: 
// Module Name: interface_out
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


module interface_out(
    //pins
    input reset,
    input enable,
    input rasberry_pi_clk_out,
    output wire data_send_sig_1,

    //connect with other module
    input signature_or_public_key,
    input [255:0] value_signature_to_send,
    input [255:0] value_public_key_to_send,

    
    
    output reg [8:0] addr_signature,
    output reg [8:0] addr_public_key,

    output reg signal_for_next

);

reg [7:0] count;
reg data_send_sig;
assign data_send_sig_1=data_send_sig;


always @(posedge rasberry_pi_clk_out or posedge reset) begin        //with every new bites you send, make reset for clear counter
    if(reset)begin
      count<=8'b0;
      data_send_sig <= 1'b0;
      addr_signature<=9'b0;
      addr_public_key<=9'b0;

    end else begin 
        if(enable) begin
            if(signature_or_public_key)begin
                data_send_sig<=value_signature_to_send[count];

                if(count==8'd255)begin
                    signal_for_next<=1'b1;
                    count<=9'b0;

                    if(addr_signature==9'd511)begin
                        addr_signature<=9'b0;
                    end else begin
                        addr_signature<=addr_signature+9'b1;
                    end
                end else begin
                    count<=count+9'b1;
                    signal_for_next<=1'b0;
                end
            end else begin
                data_send_sig<=value_public_key_to_send[count];

                if(count==8'd255)begin
                    count<=9'b0;

                    if(addr_public_key==9'd511)begin
                        addr_public_key<=9'b0;
                    end else begin
                        addr_public_key<=addr_public_key+9'b1;
                    end
                end else begin
                    count<=count+9'b1;
                end
            end
            
        
            
        end
    end

    //dokończyć
    
end

endmodule
