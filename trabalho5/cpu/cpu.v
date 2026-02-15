// ============================================================
// CPU Hack — NAND2Tetris Project 5
// Integra ALU, registradores A e D, e Program Counter (PC)
// ============================================================
`include "../../trabalho3/reg16_direct/reg16_direct.v"
`include "../../trabalho2/alu/alu.v"
`include "../../trabalho3/pc/pc.v"

module cpu (
    input  wire        clk,
    input  wire [15:0] inM,          // Valor da memória M[A]
    input  wire [15:0] instruction,  // Instrução atual (ROM)
    input  wire        reset,        // Reset do PC

    output wire [15:0] outM,         // Valor a ser escrito em M[A]
    output wire        writeM,       // Escrever em M?
    output wire [14:0] addressM,     // Endereço em M
    output wire [14:0] pc            // Próximo endereço de instrução
);

    // ===========================================================
    // 1. Decodificação da instrução
    // ===========================================================
    // bit 15 = tipo: 0 → A-instruction, 1 → C-instruction
    wire i_type = instruction[15];

    // Campos da C-instruction (só válidos quando i_type=1)
    wire a_bit = instruction[12];         // 0 → usa A, 1 → usa M

    // Bits de controle da ALU: c1..c6 = instruction[11:6]
    wire c_zx = instruction[11];
    wire c_nx = instruction[10];
    wire c_zy = instruction[9];
    wire c_ny = instruction[8];
    wire c_f  = instruction[7];
    wire c_no = instruction[6];

    // Bits de destino: d1,d2,d3 = instruction[5:3]
    wire d_A = instruction[5];  // destino A
    wire d_D = instruction[4];  // destino D
    wire d_M = instruction[3];  // destino M

    // Bits de salto: j1,j2,j3 = instruction[2:0]
    wire j1 = instruction[2];   // out < 0
    wire j2 = instruction[1];   // out = 0
    wire j3 = instruction[0];   // out > 0

    // ===========================================================
    // 2. Registrador A
    // ===========================================================
    // Carrega com:
    //   - valor da instrução (A-instruction)
    //   - saída da ALU (C-instruction com d_A=1)
    wire load_A = (~i_type) | (i_type & d_A);

    wire [15:0] a_input;
    mux16 mux_a_input (
        .ina(instruction),  // A-instruction: valor imediato
        .inb(alu_out),      // C-instruction: saída ALU
        .sel(i_type),
        .out(a_input)
    );

    wire [15:0] a_out;
    reg16_direct reg_A (
        .clk(clk),
        .load(load_A),
        .in(a_input),
        .out(a_out)
    );

    // ===========================================================
    // 3. Registrador D
    // ===========================================================
    // Carrega com saída da ALU quando C-instruction e d_D=1
    wire load_D = i_type & d_D;

    wire [15:0] d_out;
    reg16_direct reg_D (
        .clk(clk),
        .load(load_D),
        .in(alu_out),
        .out(d_out)
    );

    // ===========================================================
    // 4. MUX A/M — seleciona segunda entrada da ALU
    // ===========================================================
    wire [15:0] am_out;
    mux16 mux_am (
        .ina(a_out),   // a_bit=0: usa A
        .inb(inM),     // a_bit=1: usa M
        .sel(a_bit & i_type),
        .out(am_out)
    );

    // ===========================================================
    // 5. ALU
    // ===========================================================
    wire [15:0] alu_out;
    wire        alu_zr;  // saída == 0
    wire        alu_ng;  // saída < 0

    alu alu_unit (
        .x(d_out),
        .y(am_out),
        .zx(c_zx),
        .nx(c_nx),
        .zy(c_zy),
        .ny(c_ny),
        .f(c_f),
        .no(c_no),
        .out(alu_out),
        .zr(alu_zr),
        .ng(alu_ng)
    );

    // ===========================================================
    // 6. Lógica de salto
    // ===========================================================
    // Condição positiva: out > 0 → ~alu_ng & ~alu_zr
    wire pos = ~alu_ng & ~alu_zr;

    // Avalia condições de salto
    wire jump_cond = (j1 & alu_ng) |   // JLT: out < 0
                     (j2 & alu_zr) |   // JEQ: out == 0
                     (j3 & pos);       // JGT: out > 0

    // Salto só ocorre em C-instructions
    wire do_jump = i_type & jump_cond;

    // ===========================================================
    // 7. Program Counter (PC)
    // ===========================================================
    wire [15:0] pc_out;

    pc pc_unit (
        .clk(clk),
        .reset(reset),
        .load(do_jump),
        .inc(1'b1),         // sempre incrementa (PC decide prioridade)
        .in(a_out),         // endereço de salto vem do registrador A
        .out(pc_out)
    );

    // ===========================================================
    // 8. Saídas
    // ===========================================================
    assign outM     = alu_out;
    assign writeM   = i_type & d_M;
    assign addressM = a_out[14:0];
    assign pc       = pc_out[14:0];

endmodule
