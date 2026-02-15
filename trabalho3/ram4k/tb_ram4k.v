// tb_ram4k.v

`include "ram4k.v"

module tb_ram;

    localparam ADDR_WIDTH = 12;          
    localparam DEPTH      = 1 << ADDR_WIDTH;
    localparam LIMIT      = (DEPTH > 512) ? 512 : DEPTH;

    reg                   clk;
    reg                   load;
    reg  [ADDR_WIDTH-1:0] addr;
    reg  [15:0]           din;
    wire [15:0]           dout;

    integer i;

    ram4k #(
        .ADDR_WIDTH(ADDR_WIDTH)
    ) uut (
        .clk (clk),
        .load(load),
        .addr(addr),
        .din (din),
        .dout(dout)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $display("TESTBENCH RAM (ADDR_WIDTH=%0d, DEPTH=%0d, LIMIT=%0d)",
                 ADDR_WIDTH, DEPTH, LIMIT);

        // Arquivo VCD
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_ram);   // habilita gravação
        $dumpon;               // força início

        // Inicialização
        load = 1'b0;
        addr = {ADDR_WIDTH{1'b0}};
        din  = 16'h0000;
        @(negedge clk);

        // -------------------------
        // FASE 1: ESCRITA
        // -------------------------
        for (i = 0; i < LIMIT; i = i + 1) begin
            @(negedge clk);
            load <= 1'b1;
            addr <= i[ADDR_WIDTH-1:0];
            din  <= i;
        end

        @(negedge clk);
        load <= 1'b0;
        din  <= 16'h0000;

        // -------------------------
        // FASE 2: LEITURA (somente até LIMIT)
        // -------------------------
        for (i = 0; i < LIMIT; i = i + 1) begin
            @(negedge clk);
            addr <= i[ADDR_WIDTH-1:0];

            @(posedge clk);
            #1;
        end

        // DESLIGA O DUMP AQUI — nada mais será gravado
        $dumpoff;

        $display("Fim do teste.");
        $finish;
    end

endmodule
