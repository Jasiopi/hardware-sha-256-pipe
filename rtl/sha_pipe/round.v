module round(
    input [31:0] K,

    input [255:0] hash_values ,

    output [255:0] hash__values_tmp ,

    
    input [511:0] word,
    output [511:0] word_out

);

wire [31:0] word_t;

wire [31:0] word_0;
wire [31:0] word_1;
wire [31:0] word_9;
wire [31:0] word_14;

assign word_0=word[511:480];
assign word_1=word[479:448];
assign word_9=word[223:192];
assign word_14=word[63:32];

wire [31:0] a;
wire [31:0] b;
wire [31:0] c;
wire [31:0] d;
wire [31:0] e;
wire [31:0] f;
wire [31:0] g;
wire [31:0] h;

assign a = hash_values[255 : 224];
assign b = hash_values[223 : 192];
assign c = hash_values[191 : 160];
assign d = hash_values[159 : 128];
assign e = hash_values[127 :  96];
assign f = hash_values[95  :  64];
assign g = hash_values[63  :  32];
assign h = hash_values[31  :   0];

wire [31:0] a_p;
wire [31:0] b_p;
wire [31:0] c_p;
wire [31:0] d_p;
wire [31:0] e_p;
wire [31:0] f_p;
wire [31:0] g_p;
wire [31:0] h_p;




rejestr r(
    .K(K),
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .e(e),
    .f(f),
    .g(g),
    .h(h),

    .word(word_0),

    .a_p(a_p),
    .b_p(b_p),
    .c_p(c_p),
    .d_p(d_p),
    .e_p(e_p),
    .f_p(f_p),
    .g_p(g_p),
    .h_p(h_p)
);

word w(
    .word_14(word_14),
    .word_9(word_9),
    .word_1(word_1),
    .word_0(word_0),
    .word_t(word_t)
);

assign word_out={word[479:0],word_t};

assign hash__values_tmp={a_p,b_p,c_p,d_p,e_p,f_p,g_p,h_p};


endmodule

