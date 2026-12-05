`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/24/2026 07:49:13 PM
// Design Name: 
// Module Name: top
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


module top(
    input clk,

    input reset,
    input input_in_enable,
    input interface_bit,
    input rasberry_pi_clk_in,

    input rasberry_pi_clk_out,
    input out_reset,
    input output_out_enable,
    output send_data,
    //output data_ready_sync,
    output [7:0] LED
    );
    
assign LED[0]=input_in_enable;
assign LED[1]=signal;
assign LED[2]=full;
assign LED[3]=full_2;
assign LED[4]=fifo_empty;    
assign LED[5]=fifo_read_enable;
assign LED[6]=enable_sha;
assign LED[7]=end_sha;

wire signal;
wire [7:0] block;
reg [8:0] couter;

wire full;
wire full_2;
interfaces_in in(
    .reset(reset),
    .read_en(input_in_enable),
    .rasberry_pi_clk(rasberry_pi_clk_in),
    .message(interface_bit),
    .signal_in_interface(signal),
    .block_out(block)
    
);

reg b;

always @(posedge clk)begin 
    if(signal)begin
        b<=1'b1;
        if (!b)begin
            couter<=couter+4'd8;    
        end
        
    end else if(reset)begin
        couter<=1'b0;
    end else begin
      b<=1'b0;
    end
end

fifo fifo(
    //in
    .write_clk(rasberry_pi_clk_in),
    .write_enable(input_in_enable),
    .write_reset(reset),
    .block(block),
    .signal_to_write(signal),
    .full(full),

    //out
    .clk(clk),
    .read_enable(fifo_read_enable),
    .read_reset(reset),
    .signal_to_read(fifo_read_enable),
    .block_out(block_tem),
    .empty(fifo_empty),
    .full_2(full_2)

);

wire [7:0] block_tem;
reg [511:0] block_to_sha;
reg fifo_read_enable;
wire fifo_empty;
reg k;

always @(posedge clk)begin
    if(reset)begin
        fifo_read_enable<=1'b0;
        block_to_sha<=512'b0;
        enable_sha<=1'b0;
        k<=1'b0;
    end else if(full_2 && !fifo_empty)begin
        fifo_read_enable<=1'b1;
        block_to_sha<={block_to_sha[503:0],block_tem};
    end

    if(fifo_empty && !k)begin
        enable_sha<=1'b1;
    end

    if(end_sha)begin
        k<=1'b1;
        enable_sha<=1'b0;
    end
end

reg enable_sha;
    
sha256_pipe sha(
    .clk(clk),
    .reset(reset),
    .enable(enable_sha),
    .block(block_to_sha),
    .result(block_sha),
    .work(end_sha)
);

wire [255:0] block_sha;
wire [255:0] output_block;
wire end_sha;


fifo_one fifi_one(
    //in
    .end_sha(end_sha),
    .clk(clk),
    .block_sha(block_sha),
    .reset(reset),


    //out
    .out_reset(out_reset),
    .output_out_enable(output_out_enable),
    .rasberry_pi_clk_out(rasberry_pi_clk_out),
    .output_block(output_block),
    .data_ready_sync(data_ready_sync),
    .signal_for_next(signal_for_next)
);

wire interface_out_enable;
assign interface_out_enable=output_out_enable&&data_ready_sync;

wire signal_for_next;

interface_out out(
    .reset(out_reset),
    .enable(interface_out_enable),
    .rasberry_pi_clk_out(rasberry_pi_clk_out),
    .data_send_sig_1(send_data),
    .signature_or_public_key(1'b1),
    .value_signature_to_send(output_block),
    .signal_for_next(signal_for_next)
);





endmodule