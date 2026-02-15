`include "pc.v"

module tb_pc;

    reg clk;
    reg reset;
    reg load;
    reg inc;
    reg [15:0] in;

    wire [15:0] out;

    // Instancia PC
    pc uut (
        .clk(clk),
        .reset(reset),
        .load(load),
        .inc(inc),
        .in(in),
        .out(out)
    );

    // Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Estímulos
    initial begin
        $display("TESTBENCH DO PROGRAM COUNTER (PC)");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_pc);

        // Inicialização
        #0 reset = 1; load = 0; inc = 0; in = 0;

        // Após reset, PC deve ir para 0
        #12 reset = 0;

        // Incrementando
        #10 inc = 1;    // PC=1
        #10             // PC=2
        #10             // PC=3
        #10 inc = 0;

        // Testa load
        #10 load = 1; in = 16'h1234; // PC=0x1234
        #10 load = 0;

        // Incrementa após load
        #10 inc = 1;    // PC=0x1235
        #10 inc = 0;

        // Testa reset no meio
        #10 reset = 1;
        #10 reset = 0;

        // Load novamente
        #10 load = 1; in = 16'h00A0;
        #10 load = 0;

        #20 $finish;
    end

    initial begin
        $monitor("t=%03d | clk=%b rst=%b load=%b inc=%b in=%h | out=%h",
            $time, clk, reset, load, inc, in, out);
    end

endmodule
