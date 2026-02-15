// ============================================================
// Computer — Sistema completo Hack
// Integra CPU + ROM (instruções) + Memory (dados)
// ============================================================
`include "../cpu/cpu.v"
`include "../rom/rom32k.v"
`include "../memory/memory.v"

module computer (
    input wire clk,
    input wire reset
);

    // Sinais internos
    wire [15:0] inM;          // Dado lido da memória
    wire [15:0] instruction;  // Instrução atual da ROM
    wire [15:0] outM;         // Dado a ser escrito na memória
    wire        writeM;       // Sinal de escrita
    wire [14:0] addressM;     // Endereço de memória
    wire [14:0] pc;           // Program Counter (endereço da próxima instrução)

    // -------------------------------------------------------
    // ROM — Memória de instruções
    // -------------------------------------------------------
    rom32k rom_unit (
        .address(pc),
        .out(instruction)
    );

    // -------------------------------------------------------
    // CPU
    // -------------------------------------------------------
    cpu cpu_unit (
        .clk(clk),
        .inM(inM),
        .instruction(instruction),
        .reset(reset),
        .outM(outM),
        .writeM(writeM),
        .addressM(addressM),
        .pc(pc)
    );

    // -------------------------------------------------------
    // Memory — Dados (RAM + Screen + Keyboard)
    // -------------------------------------------------------
    memory mem_unit (
        .clk(clk),
        .load(writeM),
        .address(addressM),
        .in(outM),
        .out(inM)
    );

endmodule
