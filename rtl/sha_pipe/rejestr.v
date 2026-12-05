module rejestr(
    input [31:0] K,
    input [31:0] a,
    input [31:0] b,
    input [31:0] c,
    input [31:0] d,
    input [31:0] e,
    input [31:0] f,
    input [31:0] g,
    input [31:0] h,

    input [31:0] word,


    output [31:0] a_p,
    output [31:0] b_p,
    output [31:0] c_p,
    output [31:0] d_p,
    output [31:0] e_p,
    output [31:0] f_p,
    output [31:0] g_p,
    output [31:0] h_p

);

wire [31:0] Ch;

assign Ch=(e&f)^((~e)&g);

wire [31:0] Maj;

assign Maj=(a&b)^(a&c)^(b&c);

wire [31:0] sigma_1;

assign sigma_1={e[5:0],e[31:6]}^{e[10:0],e[31:11]}^{e[24:0],e[31:25]};

wire [31:0] sigma_0;

assign sigma_0={a[1:0],a[31:2]}^{a[12:0],a[31:13]}^{a[21:0],a[31:22]};

wire [31:0] T1;

assign T1=h+sigma_1+Ch+K+word;

wire [31:0] T2;

assign T2=sigma_0+Maj;


assign a_p=T1+T2;
assign b_p=a;
assign c_p=b;
assign d_p=c;
assign e_p=d+T1;
assign f_p=e;
assign g_p=f;
assign h_p=g;



endmodule