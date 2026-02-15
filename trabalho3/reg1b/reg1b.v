`include "../dff/dff.v"
`include "../../trabalho1/mux/mux.v"

// Registrador de 1 bit com load
module reg1b (
    input  wire clk,
    input  wire load,
    input  wire in,
    output wire out
);

    // fio interno com a saída do DFF
    wire q;

    // Mux escolhe entre o valor antigo (q) ou novo (in)
    // load = 1 → in
    // load = 0 → q (mantém valor)
    mux mux0 (
        .ina(q),    // valor armazenado
        .inb(in),   // novo valor
        .sel(load),
        .out(dff_in)
    );

    // Flip-flop recebe a saída do mux
    dff dff0 (
        .clk(clk),
        .d(dff_in),
        .q(q)
    );

    // saída externa
    assign out = q;

endmodule
