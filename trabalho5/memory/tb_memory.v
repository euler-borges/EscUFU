`include "memory.v"

module tb_memory;

    reg         clk;
    reg         load;
    reg  [14:0] address;
    reg  [15:0] in;
    wire [15:0] out;

    memory uut (
        .clk(clk),
        .load(load),
        .address(address),
        .in(in),
        .out(out)
    );

    // Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer pass_count;
    integer fail_count;

    initial begin
        $display("========================================");
        $display("     TESTBENCH DA MEMORY");
        $display("========================================");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_memory);

        pass_count = 0;
        fail_count = 0;
        load = 0;
        address = 0;
        in = 0;

        // -----------------------------------------------
        // Teste 1: Escrita e leitura na RAM (endereço 0)
        // -----------------------------------------------
        #12;
        address = 15'd0; in = 16'hABCD; load = 1;
        #10 load = 0;
        #10;
        if (out == 16'hABCD) begin
            $display("[PASS] T1: RAM[0] = %h", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T1: RAM[0] = %h (esperado ABCD)", out);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 2: Escrita e leitura na RAM (endereço 100)
        // -----------------------------------------------
        address = 15'd100; in = 16'h1234; load = 1;
        #10 load = 0;
        #10;
        if (out == 16'h1234) begin
            $display("[PASS] T2: RAM[100] = %h", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T2: RAM[100] = %h (esperado 1234)", out);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 3: RAM[0] manteve valor anterior
        // -----------------------------------------------
        address = 15'd0; load = 0;
        #10;
        if (out == 16'hABCD) begin
            $display("[PASS] T3: RAM[0] manteve = %h", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T3: RAM[0] = %h (esperado ABCD)", out);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 4: Escrita no Screen (endereço 16384 = 0x4000)
        // -----------------------------------------------
        address = 15'd16384; in = 16'hFFFF; load = 1;
        #10 load = 0;
        #10;
        if (out == 16'hFFFF) begin
            $display("[PASS] T4: Screen[0] = %h", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T4: Screen[0] = %h (esperado FFFF)", out);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 5: Leitura do Keyboard (endereço 24576 = 0x6000)
        // Injetar valor via force
        // -----------------------------------------------
        uut.kbd_reg = 16'h004B;  // simula tecla 'K'
        address = 15'd24576;
        load = 0;
        #10;
        if (out == 16'h004B) begin
            $display("[PASS] T5: Keyboard = %h (tecla K)", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T5: Keyboard = %h (esperado 004B)", out);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Resultado
        // -----------------------------------------------
        $display("");
        $display("========================================");
        $display("  Resultado: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display("========================================");

        #20 $finish;
    end

endmodule
