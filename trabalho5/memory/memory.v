// ============================================================
// Memory — Mapa de memória da plataforma Hack
// 0x0000–0x3FFF (0–16383)   → RAM 16K (dados)
// 0x4000–0x5FFF (16384–24575) → Screen 8K
// 0x6000       (24576)       → Keyboard (somente leitura)
// ============================================================
// `include "../../trabalho3/reg16_direct/reg16_direct.v"
// `include "../../trabalho3/ram16k/ram16k.v"

module memory (
    input  wire        clk,
    input  wire        load,
    input  wire [14:0] address,   // 15 bits → 32K espaço
    input  wire [15:0] in,
    output wire [15:0] out
);

    // -------------------------------------------------------
    // Decodificação de endereço
    //   address[14] = 0 → RAM (0x0000–0x3FFF)
    //   address[14] = 1, address[13] = 0 → Screen (0x4000–0x5FFF)
    //   address[14] = 1, address[13] = 1 → Keyboard (0x6000)
    // -------------------------------------------------------
    wire sel_ram    = ~address[14];
    wire sel_screen = address[14] & ~address[13];
    wire sel_kbd    = address[14] & address[13];

    wire load_ram    = load & sel_ram;
    wire load_screen = load & sel_screen;

    // -------------------------------------------------------
    // RAM 16K (16384 posições de 16 bits)
    // -------------------------------------------------------
    reg [15:0] ram [0:16383];
    wire [15:0] ram_out = ram[address[13:0]];

    always @(posedge clk) begin
        if (load_ram)
            ram[address[13:0]] <= in;
    end

    // -------------------------------------------------------
    // Screen 8K (8192 posições de 16 bits)
    // -------------------------------------------------------
    reg [15:0] screen [0:8191];
    wire [15:0] screen_out = screen[address[12:0]];

    always @(posedge clk) begin
        if (load_screen)
            screen[address[12:0]] <= in;
    end

    // -------------------------------------------------------
    // Keyboard (1 registrador de 16 bits, somente leitura)
    // Na simulação, o valor é injetado externamente via kbd_reg
    // -------------------------------------------------------
    reg [15:0] kbd_reg;
    wire [15:0] kbd_out = kbd_reg;

    // Inicializa memórias com zeros (opcional, bom para simulação)
    integer i;
    initial begin
        for (i = 0; i < 16384; i = i + 1) ram[i] = 16'h0000;
        for (i = 0; i < 8192; i = i + 1) screen[i] = 16'h0000;
        kbd_reg = 16'h0000;
    end

    // -------------------------------------------------------
    // Multiplexação da saída
    // -------------------------------------------------------
    assign out = sel_ram    ? ram_out    :
                 sel_screen ? screen_out :
                              kbd_out;

endmodule
