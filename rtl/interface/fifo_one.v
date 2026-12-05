
`timescale 1ns / 1ps

module fifo_one (
    //in 
    input  wire         end_sha,
    input  wire [255:0] block_sha,
    input  wire         clk,
    input  wire         reset,
    

    //out
    input  wire         rasberry_pi_clk_out,
    input  wire         out_reset,
    input  wire         output_out_enable,
    input  wire         signal_for_next,
    output reg  [255:0] output_block,
    output reg          data_ready_sync
);
    (* ram_style = "block" *)
    reg [255:0] bram [5:0];
    reg write_to_bram;
    reg [3:0] ptr;
    wire eneble_write_fifo;
    assign  eneble_write_fifo=end_sha && !write_to_bram;
    // Synchronizacja sygnału end_sha w domenie clk
    always @(posedge clk) begin
        if (reset) begin
            write_to_bram <= 1'b0;
            ptr<=4'b0;
        end else begin
            // Zapis tylko jednego bloku
            if (eneble_write_fifo) begin
                bram [ptr] <= block_sha;
                
                if(ptr>=4'd5)begin
                    write_to_bram <= 1'b1;
                end else begin
                    ptr<=ptr+4'b1;
                end
            end
        end
    end
    
    always @(posedge rasberry_pi_clk_out or posedge out_reset)begin
        if(out_reset)begin
            data_ready_meta <= 1'b0;
            data_ready_sync <= 1'b0;
        end else begin
        data_ready_meta <= write_to_bram;
        data_ready_sync <= data_ready_meta;
        
        end
        
    end
    
    

    // Synchronizacja flagi gotowych danych
    reg data_ready_meta;
    reg [3:0] ptr_out;
    reg read_from_bram;
    wire eneble_read_fifo;
    wire allow_next_ptr;
    
    assign allow_next_ptr=signal_for_next && !read_from_bram;
    assign eneble_read_fifo=output_out_enable && data_ready_sync;


    always @(posedge rasberry_pi_clk_out) begin
        if (out_reset) begin
            output_block    <= 256'b0;
            ptr_out<=4'b0;
            read_from_bram<=1'b0;
        end else begin
            if (eneble_read_fifo) begin
                output_block <= bram[ptr_out];
                
                if(ptr_out>=4'd5)begin
                    read_from_bram<=1'b1;
                end else if(allow_next_ptr)begin
                    ptr_out<=ptr_out+4'b1;
                end
                //dokończyc ptr
            end
            
        end
    end

endmodule
