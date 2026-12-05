`default_nettype wire

module rotr_3(
    input [31:0] word,
    output [31:0] rotr_word
);

    assign rotr_word={word[2:0],word[31:3]};

endmodule

module rotr_7(
    input [31:0] word,
    output [31:0] rotr_word
);

    assign rotr_word={word[6:0],word[31:7]};

endmodule

module rotr_10(
    input [31:0] word,
    output [31:0] rotr_word
);

    assign rotr_word={word[9:0],word[31:10]};

endmodule

module rotr_17(
    input [31:0] word,
    output [31:0] rotr_word
);

    assign rotr_word={word[16:0],word[31:17]};

endmodule

module rotr_18(
    input [31:0] word,
    output [31:0] rotr_word
);

    assign rotr_word={word[17:0],word[31:18]};

endmodule



module rotr_19(
    input [31:0] word,
    output [31:0] rotr_word
);

    assign rotr_word={word[18:0],word[31:19]};

endmodule


module shr_3(
    input [31:0] word,
    output [31:0] shr_word
);

    assign shr_word={3'b0,word[31:3]};

endmodule

module shr_10(
    input [31:0] word,
    output [31:0] shr_word
);

    assign shr_word={10'b0,word[31:10]};


endmodule


module sigma_0(
    input [31:0] word,
    output [31:0] sigma_word
);
    wire [31:0] word_rotr_7;
    wire [31:0] word_rotr_18;
    wire [31:0] word_shr_3;
    

    rotr_7 rotr_7(
        .word(word),
        .rotr_word(word_rotr_7)
    );

    rotr_18 rotr_18(
        .word(word),
        .rotr_word(word_rotr_18)
    );

    shr_3 shr_3(
        .word(word),
        .shr_word(word_shr_3)
    );

    assign sigma_word=word_rotr_7^word_rotr_18^word_shr_3;


endmodule

module sigma_1(
    input [31:0] word,
    output [31:0] sigma_word
);
    wire [31:0] word_rotr_17;
    wire [31:0] word_rotr_19;
    wire [31:0] word_shr_10;
    

    rotr_17 rotr_17(
        .word(word),
        .rotr_word(word_rotr_17)
    );

    rotr_19 rotr_19(
        .word(word),
        .rotr_word(word_rotr_19)
    );

    shr_10 shr_10(
        .word(word),
        .shr_word(word_shr_10)
    );

    assign sigma_word=word_rotr_17^word_rotr_19^word_shr_10;


endmodule
