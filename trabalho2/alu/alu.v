`ifndef ALU_V
`define ALU_V
`include "../../trabalho1/mux16/mux16.v"
`include "../../trabalho1/gnot16/gnot16.v"
`include "../../trabalho1/gand16/gand16.v"
`include "../../trabalho1/or8way/or8way.v"
`include "../../trabalho1/gor/gor.v"
`include "../../trabalho1/gnot/gnot.v"
`include "../../trabalho2/add16/add16.v"

module alu(
    input [15:0] x,        // Entrada x (16 bits)
    input [15:0] y,        // Entrada y (16 bits)
    input zx,              // Zera x
    input nx,              // Nega x (complemento de 1)
    input zy,              // Zera y
    input ny,              // Nega y (complemento de 1)
    input f,               // Função: 1=soma, 0=AND
    input no,              // Nega output
    output [15:0] out,     // Saída (16 bits)
    output zr,             // Flag: out == 0
    output ng              // Flag: out < 0 (bit mais significativo)
);

    wire [15:0] x1, x2, y1, y2;
    wire [15:0] fxy;
    wire [15:0] result;
    
    // Estágio 1: Zerar x se zx=1
    mux16 mux_zx(
        .ina(x),
        .inb(16'b0),
        .sel(zx),
        .out(x1)
    );
    
    // Estágio 2: Negar x se nx=1
    gnot16 not_x(.ina(x1), .out(x2_temp));

    mux16 mux_nx(
        .ina(x1),
        .inb(x2_temp),
        .sel(nx),
        .out(x2)
    );
    
    // Estágio 3: Zerar y se zy=1
    mux16 mux_zy(
        .ina(y),
        .inb(16'b0),
        .sel(zy),
        .out(y1)
    );
    
    // Estágio 4: Negar y se ny=1
    gnot16 not_y(.ina(y1), .out(y2_temp));
    mux16 mux_ny(
        .ina(y1),
        .inb(y2_temp),
        .sel(ny),
        .out(y2)
    );
    
    // Estágio 5: Aplicar função (f=1: soma, f=0: AND)
    add16 add_xy(.ina(x2), .inb(y2), .out(sum_xy));
    gand16 and_xy_g(.ina(x2), .inb(y2), .out(and_xy));
    mux16 mux_f(
        .ina(and_xy),
        .inb(sum_xy),
        .sel(f),
        .out(fxy)
    );
    
    // Estágio 6: Negar output se no=1
    gnot16 not_out(.ina(fxy), .out(not_fxy));
    mux16 mux_no(
        .ina(fxy),
        .inb(not_fxy),
        .sel(no),
        .out(result)
    );
    
    // Saída
    assign out = result;
    
    // Flag ng: bit mais significativo (negativo se 1)
    assign ng = result[15];
    
    // Flag zr: 1 se out == 0
    wire or_low, or_high, or_all;
    or8way or8_low(.in(result[7:0]), .out(or_low));
    or8way or8_high(.in(result[15:8]), .out(or_high));
    gor or_final(.ina(or_low), .inb(or_high), .out(or_all));
    gnot not_zr(.in(or_all), .out(zr));
    
    // Wires temporários
    wire [15:0] x2_temp, y2_temp, sum_xy, and_xy, not_fxy;

endmodule
`endif