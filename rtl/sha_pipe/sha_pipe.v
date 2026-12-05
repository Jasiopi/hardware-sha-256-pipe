module sha256_pipe(
    input wire clk,
    input wire reset,
    input wire enable,
    input wire [511:0] block,


    output reg [255:0] result,

    output reg work,
    output reg [9:0] counter
);

//stałe sha

reg [31:0] K [0:63];
initial begin
         K[0] = 32'h428a2f98;
         K[1] = 32'h71374491;
         K[2] = 32'hb5c0fbcf;
         K[3] = 32'he9b5dba5;
         K[4] = 32'h3956c25b;
         K[5] = 32'h59f111f1;
         K[6] = 32'h923f82a4;
         K[7] = 32'hab1c5ed5;
         K[8] = 32'hd807aa98;
         K[9] = 32'h12835b01;
         K[10] = 32'h243185be;
         K[11] = 32'h550c7dc3;
         K[12] = 32'h72be5d74;
         K[13] = 32'h80deb1fe;
         K[14] = 32'h9bdc06a7;
         K[15] = 32'hc19bf174;
         K[16] = 32'he49b69c1;
         K[17] = 32'hefbe4786;
         K[18] = 32'h0fc19dc6;
         K[19] = 32'h240ca1cc;
         K[20] = 32'h2de92c6f;
         K[21] = 32'h4a7484aa;
         K[22] = 32'h5cb0a9dc;
         K[23] = 32'h76f988da;
         K[24] = 32'h983e5152;
         K[25] = 32'ha831c66d;
         K[26] = 32'hb00327c8;
         K[27] = 32'hbf597fc7;
         K[28] = 32'hc6e00bf3;
         K[29] = 32'hd5a79147;
         K[30] = 32'h06ca6351;
         K[31] = 32'h14292967;
         K[32] = 32'h27b70a85;
         K[33] = 32'h2e1b2138;
         K[34] = 32'h4d2c6dfc;
         K[35] = 32'h53380d13;
         K[36] = 32'h650a7354;
         K[37] = 32'h766a0abb;
         K[38] = 32'h81c2c92e;
         K[39] = 32'h92722c85;
         K[40] = 32'ha2bfe8a1;
         K[41] = 32'ha81a664b;
         K[42] = 32'hc24b8b70;
         K[43] = 32'hc76c51a3;
         K[44] = 32'hd192e819;
         K[45] = 32'hd6990624;
         K[46] = 32'hf40e3585;
         K[47] = 32'h106aa070;
         K[48] = 32'h19a4c116;
         K[49] = 32'h1e376c08;
         K[50] = 32'h2748774c;
         K[51] = 32'h34b0bcb5;
         K[52] = 32'h391c0cb3;
         K[53] = 32'h4ed8aa4a;
         K[54] = 32'h5b9cca4f;
         K[55] = 32'h682e6ff3;
         K[56] = 32'h748f82ee;
         K[57] = 32'h78a5636f;
         K[58] = 32'h84c87814;
         K[59] = 32'h8cc70208;
         K[60] = 32'h90befffa;
         K[61] = 32'ha4506ceb;
         K[62] = 32'hbef9a3f7;
         K[63] = 32'hc67178f2;
end


reg [511:0] word [63:0];
wire [511:0] word_tmp [63:0];



reg [255:0] hash_values [63:0];
wire [255:0] hash__values_tmp [63:0];

reg enable_work;

integer j;

always @(posedge clk)begin

    if(enable)begin
        enable_work<=1'b1;
    end

    if(counter>=576)begin
        enable_work<=1'b0;
        work<=1'b0;
    end

    if(reset)begin
        counter<=10'b0;
        hash_values[0]<={32'h6a09e667,32'hbb67ae85,32'h3c6ef372,32'ha54ff53a,32'h510e527f,32'h9b05688c,32'h1f83d9ab,32'h5be0cd19};
        word[0]<=0;
        work<=1'b0;
        enable_work<=1'b0;
    end else if(enable_work) begin
            counter<=counter+1'b1;
            if(counter==63)begin 
                work<=1'b1;
            end
                

            word[0]<=block;

                

            // zrobić piplining

            for(j=1;j<64;j=j+1)begin
                word[j]<=word_tmp[j-1];

                hash_values[j]<=hash__values_tmp[j-1];

            end

                result<={
                        32'h6a09e667+hash__values_tmp[63][255 : 224],
                        32'hbb67ae85+hash__values_tmp[63][223 : 192],
                        32'h3c6ef372+hash__values_tmp[63][191 : 160],
                        32'ha54ff53a+hash__values_tmp[63][159 : 128],
                        32'h510e527f+hash__values_tmp[63][127 :  96],
                        32'h9b05688c+hash__values_tmp[63][95  :  64],
                        32'h1f83d9ab+hash__values_tmp[63][63  :  32],
                        32'h5be0cd19+hash__values_tmp[63][31  :   0]
                        };

    end


end

genvar i;

generate
    for(i=0;i<64;i=i+1)begin
        round r(
            .K(K[i]),
            .word(word[i]),
            .word_out(word_tmp[i]),
            .hash_values(hash_values[i]),
            .hash__values_tmp(hash__values_tmp[i])
        );

    end


endgenerate




endmodule


