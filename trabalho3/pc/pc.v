`ifndef PC_V
`define PC_V
`include "../../trabalho3/reg16_direct/reg16_direct.v"   // pode trocar pelo estrutural se quiser
`include "../../trabalho1/mux16/mux16.v"
`include "../../trabalho2/inc16/inc16.v"

// Program Counter (PC)
module pc (
    input  wire        clk,
    input  wire        reset,  // alta → zera PC
    input  wire        load,   // alta → carrega "in"
    input  wire        inc,    // alta → incrementa PC
    input  wire [15:0] in,
    output wire [15:0] out
);

    wire [15:0] out_reg;     // saída do registrador
    wire [15:0] incremented; // out+1
    wire [15:0] mux_inc_out; // saída do mux inc/load
    wire [15:0] mux_load_out;

    // Incrementa out_reg
    inc16 inc_unit (
        .ina(out_reg),
        .out(incremented)
    );

    // Escolha entre manter ou incrementar
    // if inc == 1 → incremented
    // else → out_reg (valor atual)
    mux16 mux_inc (
        .ina(out_reg),
        .inb(incremented),
        .sel(inc),
        .out(mux_inc_out)
    );

    // Escolha entre carregar "in" ou resultado do incremento
    // if load == 1 → in
    // else → mux_inc_out
    mux16 mux_load (
        .ina(mux_inc_out),
        .inb(in),
        .sel(load),
        .out(mux_load_out)
    );

    // Reset final:
    // if reset == 1 → 0
    // else → mux_load_out
    wire [15:0] next_value = reset ? 16'h0000 : mux_load_out;

    // Registrador principal
    reg16_direct reg_pc (
        .clk(clk),
        .load(1'b1),   // sempre armazena next_value
        .in(next_value),
        .out(out_reg)
    );

    assign out = out_reg;

endmodule
`endif
