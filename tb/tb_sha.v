`timescale 1ns/10ps

module test_sha_pipe;

    reg clk;
    reg reset;
    reg [511:0] block;
    reg enable;
    wire end_work;
    wire [255:0] result;

sha256_pipe p1(
    .clk(clk),
    .block(block),
    .reset(reset),
    .enable(enable),
    .result(result),
    .work(end_work)
);


initial begin
    clk = 0;
    forever begin
    #5 clk = ~clk;
 end 
end


initial begin
    $dumpfile("test_sha_pipe.vcd");
    $dumpvars(0,test_sha_pipe);
    #5
    assign reset=1'b1;
    assign enable=1'b0;
    #5
    assign enable=1'b1;
    assign reset=1'b0;
    assign block=3'b0;
    #10
    assign block={8'b01100001,1'b1,499'b0,4'b1000};
    #10
    assign block={8'b01100001,8'b01100010,1'b1,490'b0,5'b10000};
    #10
    assign block={8'b01100001,8'b01100010,8'b01100011,1'b1,482'b0,5'b11000};
    #10
    assign block={72'b011000010111001001101011011000010110010001101001011101010111001101111010,1'b1,432'b0,7'b1001000};

    #10
    assign block={256'b0010010110100000011101110111011111111110101000110100101100011101011111111111001111110001101110111001100111100011000000010010001010001000011010110111100001001001001011010000010110101001100000010011101001100001101100000100011100110000101010011101011011100011,1'b1,246'b0,9'b100000000};
    #10
    assign block={256'b0010010110100000011101110111011111111110101000110100101100011101011111111111001111110001101110111001100111100011000000010010001010001000011010110111100001001001001011010000010110101001100000010011101001100001101100000100011100110000101010011101011011100011,1'b1,191'b0,64'd256};

    @(posedge end_work);
    $display("dla 'a' wynik %h",result);
    #10
    $display("adla 'ab' wynik %h",result);
    #10
    $display("dla 'abc' wynik %h",result);
    #10
    $display("dla 'arkadiusz' wynik %h",result);

    #10
    $display("dla 'liczby losowje podpisu' wynik %h",result);   
    #10
    $display("dla 'liczby dfgdfg' wynik %h",result);
    $display("robimy reset");
    #5
    assign reset=1'b1;
    assign enable=1'b0;
    #10
    assign enable=1'b1;
    assign reset=1'b0;
    assign block=3'b0;
    #10
    assign block={8'b01100001,1'b1,499'b0,4'b1000};
    #10
    assign block={8'b01100001,8'b01100010,1'b1,490'b0,5'b10000};
    #10
    assign block={8'b01100001,8'b01100010,8'b01100011,1'b1,482'b0,5'b11000};
    #10
    assign block={72'b011000010111001001101011011000010110010001101001011101010111001101111010,1'b1,432'b0,7'b1001000};

    #10
    assign block={256'b0010010110100000011101110111011111111110101000110100101100011101011111111111001111110001101110111001100111100011000000010010001010001000011010110111100001001001001011010000010110101001100000010011101001100001101100000100011100110000101010011101011011100011,1'b1,246'b0,9'b100000000};
    #10
    assign block={256'b0010010110100000011101110111011111111110101000110100101100011101011111111111001111110001101110111001100111100011000000010010001010001000011010110111100001001001001011010000010110101001100000010011101001100001101100000100011100110000101010011101011011100011,1'b1,191'b0,64'd256};

    @(posedge end_work);
    $display("dla 'a' wynik %h",result);
    #10
    $display("adla 'ab' wynik %h",result);
    #10
    $display("dla 'abc' wynik %h",result);
    #10
    $display("dla 'arkadiusz' wynik %h",result);

    #10
    $display("dla 'liczby losowje podpisu' wynik %h",result);   
    #10
    $display("dla 'liczby dfgdfg' wynik %h",result);


    

    $finish;
end

endmodule