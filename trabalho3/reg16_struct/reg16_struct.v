`include "../reg1b/reg1b.v"

// Registrador de 16 bits construído a partir de 16 registradores de 1 bit
module reg16_struct (
    input  wire        clk,
    input  wire        load,
    input  wire [15:0] in,
    output wire [15:0] out
);

    // Geração de 16 instâncias de reg1b
    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_reg1b
            reg1b reg_bit (
                .clk (clk),
                .load(load),
                .in  (in[i]),
                .out (out[i])
            );
        end
    endgenerate

endmodule
