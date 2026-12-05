`timescale 100ns/100ps
`timescale 100ns/100ps

module test_top;
reg clk;
reg reset;

//piny

reg input_in_enable;
reg interface_bit;
reg rasberry_pi_clk_in;
reg signal_for_next_bits;


reg out_reset;
reg output_out_enable;
reg rasberry_pi_clk_out;
wire send_data;


reg [511:0] block;
integer i;

top top(
    .clk(clk),
    .reset(reset),
    

    .input_in_enable(input_in_enable),
    .interface_bit(interface_bit),
    .rasberry_pi_clk_in(rasberry_pi_clk_in),


    .out_reset(out_reset),
    .output_out_enable(output_out_enable),
    .send_data(send_data),
    .rasberry_pi_clk_out(rasberry_pi_clk_out)

);


initial begin
    clk=0;
    forever begin
        #5 clk=~clk;
    end
end

initial begin
    rasberry_pi_clk_in=0;
    forever begin
        #10 rasberry_pi_clk_in=~rasberry_pi_clk_in;
    end
end

initial begin
    rasberry_pi_clk_out=0;
    forever begin
        #10 rasberry_pi_clk_out=~rasberry_pi_clk_out;
    end
end

initial begin
    $dumpfile("test_top.vcd");
    $dumpvars(0,test_top);
    #5
    block= {8'b01100001, 1'b1, 499'b0, 4'b1000};

    reset=1'b0;
    input_in_enable=1'b0;
    interface_bit=1'b0;
    rasberry_pi_clk_in=1'b0;
    #5
    reset=1'b1;
    #10
    reset=1'b0;

    #20
    input_in_enable=1'b1;
    //początek nadawania
    for (i = 511; i >= 0; i = i - 1) begin
            @(negedge rasberry_pi_clk_in);
            interface_bit = block[i];
        end

    // Koniec transmisji
    @(negedge rasberry_pi_clk_in);
    input_in_enable = 1'b1;
    @(negedge rasberry_pi_clk_in);
    input_in_enable = 1'b0;

    #100;


    out_reset=1'b1;
    #20
    out_reset=1'b0;
    output_out_enable=1'b1;

    #10000

    $finish;

end


endmodule