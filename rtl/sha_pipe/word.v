module word(

    input [31:0] word_14,
    input [31:0] word_9,
    input [31:0] word_1,
    input [31:0] word_0,
    output  [31:0] word_t
);

wire [31:0] sigma_0_w;
wire [31:0] sigma_1_w;

sigma_0 s0(
    .word(word_1),
    .sigma_word(sigma_0_w)
);

sigma_1 s1(
    .word(word_14),
    .sigma_word(sigma_1_w)
);


assign word_t=sigma_0_w+word_9+sigma_1_w+word_0;


endmodule