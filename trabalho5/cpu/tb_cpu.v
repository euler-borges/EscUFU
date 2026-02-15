`include "cpu.v"

module tb_cpu;

    reg         clk;
    reg  [15:0] inM;
    reg  [15:0] instruction;
    reg         reset;

    wire [15:0] outM;
    wire        writeM;
    wire [14:0] addressM;
    wire [14:0] pc;

    // Instancia CPU
    cpu uut (
        .clk(clk),
        .inM(inM),
        .instruction(instruction),
        .reset(reset),
        .outM(outM),
        .writeM(writeM),
        .addressM(addressM),
        .pc(pc)
    );

    // Clock: período de 10 unidades (subida em 5,15,25...)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer pass_count;
    integer fail_count;

    // -------------------------------------------------------
    // Tarefa auxiliar: aplica uma instrução e espera 1 ciclo
    // Muda a instrução no meio do ciclo (clk=0),
    // espera borda de subida processar, depois verifica
    // -------------------------------------------------------
    task apply_instruction;
        input [15:0] instr;
        begin
            @(negedge clk);         // espera clock cair
            instruction = instr;    // aplica instrução
            @(posedge clk);         // espera borda de subida (processa)
            #1;                     // pequeno atraso para sinais propagarem
        end
    endtask

    // Estímulos
    initial begin
        $display("========================================");
        $display("     TESTBENCH DA CPU HACK");
        $display("========================================");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_cpu);

        pass_count = 0;
        fail_count = 0;

        // Início: reset
        inM = 16'h0000;
        instruction = 16'h0000;
        reset = 1;

        @(posedge clk); #1;
        @(posedge clk); #1;
        reset = 0;

        // -----------------------------------------------
        // Teste 1: A-instruction → @5
        // Deve carregar 5 no registrador A
        // -----------------------------------------------
        apply_instruction(16'b0000000000000101);  // @5
        if (addressM == 15'd5) begin
            $display("[PASS] T1: @5 → addressM=%0d", addressM);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T1: @5 → addressM=%0d (esperado 5)", addressM);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 2: C-instruction → D=A
        // comp=A (0110000), dest=D (010), jump=null (000)
        // D deve receber o valor de A (=5)
        // -----------------------------------------------
        apply_instruction(16'b1110110000010000);  // D=A
        if (outM == 16'd5) begin
            $display("[PASS] T2: D=A → outM=%0d (D=5)", outM);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T2: D=A → outM=%0d (esperado 5)", outM);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 3: A-instruction → @3
        // -----------------------------------------------
        apply_instruction(16'b0000000000000011);  // @3
        if (addressM == 15'd3) begin
            $display("[PASS] T3: @3 → addressM=%0d", addressM);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T3: @3 → addressM=%0d (esperado 3)", addressM);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 4: C-instruction → D=D+A
        // comp=D+A (0000010), dest=D (010), jump=null (000)
        // D(=5) + A(=3) = 8
        // Verificamos o valor de D após latching via instrução "D" (comp=D)
        // -----------------------------------------------
        apply_instruction(16'b1110000010010000);  // D=D+A → D deve receber 8
        // Agora checamos o valor de D: aplicamos uma instrução que mostra D
        // @0 (A-instruction neutra, não altera D)
        apply_instruction(16'b0000000000000000);  // @0
        // Agora comp=D sem dest: 1110001100000000
        @(negedge clk);
        instruction = 16'b1110001100000000;  // comp=D, dest=null, jump=null
        #1; // sinais combinacionais propagam: outM = D
        if (outM == 16'd8) begin
            $display("[PASS] T4: D=D+A → D=%0d", outM);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T4: D=D+A → D=%0d (esperado 8)", outM);
            fail_count = fail_count + 1;
        end
        @(posedge clk); #1; // completa o ciclo

        // -----------------------------------------------
        // Teste 5: A-instruction → @0
        // -----------------------------------------------
        apply_instruction(16'b0000000000000000);  // @0
        if (addressM == 15'd0) begin
            $display("[PASS] T5: @0 → addressM=%0d", addressM);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T5: @0 → addressM=%0d (esperado 0)", addressM);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 6: C-instruction → M=D
        // comp=D (0001100), dest=M (001), jump=null (000)
        // Deve escrever D=8 em M[0], writeM=1
        // -----------------------------------------------
        apply_instruction(16'b1110001100001000);  // M=D
        if (outM == 16'd8 && writeM == 1) begin
            $display("[PASS] T6: M=D → outM=%0d, writeM=%0b", outM, writeM);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T6: M=D → outM=%0d, writeM=%0b (esperado 8, 1)", outM, writeM);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 7: JMP incondicional
        // @100 + 0;JMP → PC deve ir para 100
        // -----------------------------------------------
        apply_instruction(16'b0000000001100100);  // @100
        apply_instruction(16'b1110101010000111);  // 0;JMP
        if (pc == 15'd100) begin
            $display("[PASS] T7: 0;JMP → pc=%0d (saltou para 100)", pc);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T7: 0;JMP → pc=%0d (esperado 100)", pc);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 8: Reset → PC volta a 0
        // -----------------------------------------------
        @(negedge clk);
        reset = 1;
        @(posedge clk); #1;
        if (pc == 15'd0) begin
            $display("[PASS] T8: reset → pc=%0d", pc);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T8: reset → pc=%0d (esperado 0)", pc);
            fail_count = fail_count + 1;
        end
        @(negedge clk);
        reset = 0;

        // -----------------------------------------------
        // Teste 9: D;JGT com D=-1 (não deve saltar)
        // -----------------------------------------------
        apply_instruction(16'b0000000000000000);  // @0
        apply_instruction(16'b1110110000010000);  // D=A → D=0
        apply_instruction(16'b1110001110010000);  // D=D-1 → D=-1
        apply_instruction(16'b0000000011001000);  // @200

        apply_instruction(16'b1110001100000001);  // D;JGT
        if (pc != 15'd200) begin
            $display("[PASS] T9: D;JGT com D=-1 → pc=%0d (não saltou)", pc);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T9: D;JGT com D=-1 → pc=%0d (não deveria saltar)", pc);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Teste 10: D;JLT com D=-1 (deve saltar para 200)
        // -----------------------------------------------
        apply_instruction(16'b0000000011001000);  // @200
        apply_instruction(16'b1110001100000100);  // D;JLT
        if (pc == 15'd200) begin
            $display("[PASS] T10: D;JLT com D=-1 → pc=%0d (saltou para 200)", pc);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T10: D;JLT com D=-1 → pc=%0d (esperado 200)", pc);
            fail_count = fail_count + 1;
        end

        // -----------------------------------------------
        // Resultado final
        // -----------------------------------------------
        $display("");
        $display("========================================");
        $display("  Resultado: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display("========================================");

        #20 $finish;
    end

endmodule
