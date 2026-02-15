`include "../../trabalho3/reg16_direct/reg16_direct.v"

module ram16k #(
    parameter ADDR_WIDTH = 14    // <--- MUDE AQUI: 3, 6, 9, 12, 14
)(
    input  wire                  clk,
    input  wire                  load,   // write enable
    input  wire [ADDR_WIDTH-1:0] addr,   // endereço
    input  wire [15:0]           din,    // dado de entrada
    output wire [15:0]           dout    // dado de saída
);

    localparam DEPTH = 1 << ADDR_WIDTH;  // número de posições

    // Saída de cada registrador
    wire [15:0] q [0:DEPTH-1];

    // ---------------------------------------------------------
    // Instancia DEPTH registradores de 16 bits
    // Cada um só é carregado quando:
    //   load = 1  E  addr == seu índice
    // ---------------------------------------------------------
    genvar i;
    generate
        for (i = 0; i < DEPTH; i = i + 1) begin : gen_regs
            reg16_direct reg_cell (
                .clk (clk),
                .load(load && (addr == i[ADDR_WIDTH-1:0])),
                .in  (din),
                .out (q[i])
            );
        end
    endgenerate

    // ---------------------------------------------------------
    // Leitura: multiplexa a saída correspondente ao endereço
    // (addr seleciona qual registrador está sendo lido)
    // ---------------------------------------------------------
    assign dout = q[addr];

endmodule
