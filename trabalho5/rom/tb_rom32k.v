`include "rom32k.v"

module tb_rom32k;

    reg  [14:0] address;
    wire [15:0] out;

    rom32k uut (
        .address(address),
        .out(out)
    );

    integer pass_count;
    integer fail_count;

    initial begin
        $display("========================================");
        $display("     TESTBENCH DA ROM 32K");
        $display("========================================");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_rom32k);

        pass_count = 0;
        fail_count = 0;

        // Carrega programa add.bin
        $readmemb("../../trabalho6/add.bin", uut.mem);

        // add.bin:
        // 0: 0000000000000010  → @2
        // 1: 1110110000010000  → D=A
        // 2: 0000000000000011  → @3
        // 3: 1110000010010000  → D=D+A
        // 4: 0000000000000000  → @0
        // 5: 1110001100001000  → M=D

        #10 address = 15'd0;
        #10;
        if (out == 16'b0000000000000010) begin
            $display("[PASS] T1: ROM[0] = %b (@2)", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T1: ROM[0] = %b (esperado 0000000000000010)", out);
            fail_count = fail_count + 1;
        end

        #10 address = 15'd1;
        #10;
        if (out == 16'b1110110000010000) begin
            $display("[PASS] T2: ROM[1] = %b (D=A)", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T2: ROM[1] = %b (esperado 1110110000010000)", out);
            fail_count = fail_count + 1;
        end

        #10 address = 15'd5;
        #10;
        if (out == 16'b1110001100001000) begin
            $display("[PASS] T3: ROM[5] = %b (M=D)", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T3: ROM[5] = %b (esperado 1110001100001000)", out);
            fail_count = fail_count + 1;
        end

        // Endereço fora do programa → deve ser 0
        #10 address = 15'd100;
        #10;
        if (out == 16'h0000) begin
            $display("[PASS] T4: ROM[100] = %h (vazio)", out);
            pass_count = pass_count + 1;
        end else begin
            $display("[FAIL] T4: ROM[100] = %h (esperado 0000)", out);
            fail_count = fail_count + 1;
        end

        $display("");
        $display("========================================");
        $display("  Resultado: %0d PASS, %0d FAIL", pass_count, fail_count);
        $display("========================================");

        #20 $finish;
    end

endmodule
