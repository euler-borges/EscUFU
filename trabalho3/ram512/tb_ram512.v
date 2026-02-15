// tb_ram.v

`include "ram512.v"

module tb_ram;

    // ==========================================
    // PARAMETRO A AJUSTAR PARA TROCAR O TAMANHO
    // ==========================================
    localparam ADDR_WIDTH = 9;          
    localparam DEPTH      = 1 << ADDR_WIDTH;

    // Sinais de teste
    reg                  clk;
    reg                  load;
    reg  [ADDR_WIDTH-1:0] addr;
    reg  [15:0]          din;
    wire [15:0]          dout;

    integer i;

    // Instancia a RAM
    ram512 #(
        .ADDR_WIDTH(ADDR_WIDTH)
    ) uut (
        .clk (clk),
        .load(load),
        .addr(addr),
        .din (din),
        .dout(dout)
    );

    // Geração de clock (período = 10 unidades de tempo)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Estímulos
    initial begin
        $display("TESTBENCH RAM (ADDR_WIDTH=%0d, DEPTH=%0d)", ADDR_WIDTH, DEPTH);
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_ram);

        // Inicialização
        load = 1'b0;
        addr = {ADDR_WIDTH{1'b0}};
        din  = 16'h0000;
        @(negedge clk);

        // -------------------------
        // FASE 1: ESCRITA
        // Escreve o valor i na posição i
        // -------------------------
        $display("== FASE 1: ESCRITA ==");
        for (i = 0; i < DEPTH; i = i + 1) begin
            @(negedge clk);
            load <= 1'b1;
            addr <= i[ADDR_WIDTH-1:0];
            din  <= i;  // valor igual ao índice
        end

        // Para de escrever
        @(negedge clk);
        load <= 1'b0;
        din  <= 16'h0000;

        // -------------------------
        // FASE 2: LEITURA
        // Lê todas as posições e verifica
        // -------------------------
        $display("== FASE 2: LEITURA ==");
        for (i = 0; i < DEPTH; i = i + 1) begin
            @(negedge clk);
            addr <= i[ADDR_WIDTH-1:0];

            @(posedge clk);
            #1; // tempo p/ estabilizar

            $display("t=%0t | addr=%0d -> dout=%0d (0x%0h)",
                     $time, i, dout, dout);

            if (dout !== i[15:0]) begin
                $display("ERRO: endereco %0d esperado=%0d lido=%0d",
                         i, i, dout);
            end
        end

        $display("Fim do teste.");
        $finish;
    end

endmodule
