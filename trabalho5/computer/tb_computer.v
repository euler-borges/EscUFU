`include "computer.v"

module tb_computer;

    reg clk;
    reg reset;

    computer uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock: período de 10 unidades
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer pass_count;
    integer fail_count;

    initial begin
        $display("========================================");
        $display("     TESTBENCH DO COMPUTER HACK");
        $display("========================================");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_computer);

        pass_count = 0;
        fail_count = 0;

        // =============================================
        // TESTE 1: Programa add.bin (R0 = 2 + 3 = 5)
        // =============================================
        $display("");
        $display("--- Teste 1: add.bin (R0 = 2+3 = 5) ---");

        $readmemb("add.bin", uut.rom_unit.mem);

        // Reset
        reset = 1;
        #20 reset = 0;

        // Executa ciclos suficientes para o programa completar
        // add.bin tem 6 instruções + loop final
        #200;

        // Verifica RAM[0] = 5
        if (uut.mem_unit.ram[0] == 16'd5) begin
            $display("[PASS] T1: RAM[0] = %d (2+3=5)", uut.mem_unit.ram[0]);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T1: RAM[0] = %d (esperado 5)", uut.mem_unit.ram[0]);
            fail_count = fail_count + 1;
        end

        // =============================================
        // TESTE 2: Programa mul.bin (R0 = R1*R2 = 3*4 = 12)
        // =============================================
        $display("");
        $display("--- Teste 2: mul.bin (R0 = 3*4 = 12) ---");

        // Limpa ROM
        begin : clear_rom
            integer i;
            for (i = 0; i < 32768; i = i + 1)
                uut.rom_unit.mem[i] = 16'h0000;
        end

        // Carrega mul.bin
        $readmemb("mul.bin", uut.rom_unit.mem);

        // Inicializa R1=3, R2=4
        uut.mem_unit.ram[1] = 16'd3;
        uut.mem_unit.ram[2] = 16'd4;
        uut.mem_unit.ram[0] = 16'd0;
        uut.mem_unit.ram[3] = 16'd0;

        // Reset
        reset = 1;
        #20 reset = 0;

        // Programa mul tem loop, precisa de mais ciclos
        #2000;

        // Verifica RAM[0] = 12
        if (uut.mem_unit.ram[0] == 16'd12) begin
            $display("[PASS] T2: RAM[0] = %d (3*4=12)", uut.mem_unit.ram[0]);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T2: RAM[0] = %d (esperado 12)", uut.mem_unit.ram[0]);
            fail_count = fail_count + 1;
        end

        // =============================================
        // Resultado final
        // =============================================
        $display("");
        $display("========================================");
        $display("  Resultado: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display("========================================");

        #20 $finish;
    end

    // Monitor: acompanha PC e RAM[0]
    initial begin
        $monitor("t=%05d | clk=%b rst=%b | pc=%d | instr=%b | RAM[0]=%d RAM[1]=%d RAM[2]=%d",
            $time, clk, reset,
            uut.cpu_unit.pc,
            uut.rom_unit.out,
            uut.mem_unit.ram[0],
            uut.mem_unit.ram[1],
            uut.mem_unit.ram[2]);
    end

endmodule
