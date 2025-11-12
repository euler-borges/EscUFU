// modulos usados
`include "alu.v"

module tb_alu;
    reg [15:0] x, y;
    reg zx, nx, zy, ny, f, no;
    wire [15:0] out;
    wire zr, ng;


    // Instancia da UUT (Unit Under Test)
    alu uut (.x(x), .y(y), .zx(zx), .nx(nx), .zy(zy), .ny(ny), .f(f), .no(no), .out(out), .zr(zr), .ng(ng));
    // Como os sinais irao variar durante a simulacao
    initial begin
    $display("Testbench para gate alu");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_alu);

    x = 16'd10; y = 16'd20;

    zx=1; nx=0; zy=1; ny=0; f=1; no=0; #10;
    $display("0: out=%d (esperado: 0), zr=%b, ng=%b", out, zr, ng);
    
    // Teste: 1
    zx=1; nx=1; zy=1; ny=1; f=1; no=1; #10;
    $display("1: out=%d (esperado: 1), zr=%b, ng=%b", out, zr, ng);
    
    // Teste: -1
    zx=1; nx=1; zy=1; ny=0; f=1; no=0; #10;
    $display("-1: out=%d (esperado: -1), zr=%b, ng=%b", $signed(out), zr, ng);
    
    // Teste: x
    zx=0; nx=0; zy=1; ny=1; f=0; no=0; #10;
    $display("x: out=%d (esperado: %d), zr=%b, ng=%b", out, x, zr, ng);
    
    // Teste: y
    zx=1; nx=1; zy=0; ny=0; f=0; no=0; #10;
    $display("y: out=%d (esperado: %d), zr=%b, ng=%b", out, y, zr, ng);
    
    // Teste: !x
    zx=0; nx=0; zy=1; ny=1; f=0; no=1; #10;
    $display("!x: out=%b (esperado: %b), zr=%b, ng=%b", out, ~x, zr, ng);
    
    // Teste: !y
    zx=1; nx=1; zy=0; ny=0; f=0; no=1; #10;
    $display("!y: out=%b (esperado: %b), zr=%b, ng=%b", out, ~y, zr, ng);
    
    // Teste: -x
    zx=0; nx=0; zy=1; ny=1; f=1; no=1; #10;
    $display("-x: out=%d (esperado: %d), zr=%b, ng=%b", $signed(out), -$signed(x), zr, ng);
    
    // Teste: -y
    zx=1; nx=1; zy=0; ny=0; f=1; no=1; #10;
    $display("-y: out=%d (esperado: %d), zr=%b, ng=%b", $signed(out), -$signed(y), zr, ng);
    
    // Teste: x+1
    zx=0; nx=1; zy=1; ny=1; f=1; no=1; #10;
    $display("x+1: out=%d (esperado: %d), zr=%b, ng=%b", out, x+1, zr, ng);
    
    // Teste: y+1
    zx=1; nx=1; zy=0; ny=1; f=1; no=1; #10;
    $display("y+1: out=%d (esperado: %d), zr=%b, ng=%b", out, y+1, zr, ng);
    
    // Teste: x-1
    zx=0; nx=0; zy=1; ny=1; f=1; no=0; #10;
    $display("x-1: out=%d (esperado: %d), zr=%b, ng=%b", out, x-1, zr, ng);
    
    // Teste: y-1
    zx=1; nx=1; zy=0; ny=0; f=1; no=0; #10;
    $display("y-1: out=%d (esperado: %d), zr=%b, ng=%b", out, y-1, zr, ng);
    
    // Teste: x+y
    zx=0; nx=0; zy=0; ny=0; f=1; no=0; #10;
    $display("x+y: out=%d (esperado: %d), zr=%b, ng=%b", out, x+y, zr, ng);
    
    // Teste: x-y
    zx=0; nx=1; zy=0; ny=0; f=1; no=1; #10;
    $display("x-y: out=%d (esperado: %d), zr=%b, ng=%b", $signed(out), $signed(x-y), zr, ng);
    
    // Teste: y-x
    zx=0; nx=0; zy=0; ny=1; f=1; no=1; #10;
    $display("y-x: out=%d (esperado: %d), zr=%b, ng=%b", $signed(out), $signed(y-x), zr, ng);
    
    // Teste: x&y
    zx=0; nx=0; zy=0; ny=0; f=0; no=0; #10;
    $display("x&y: out=%b (esperado: %b), zr=%b, ng=%b", out, x&y, zr, ng);
    
    // Teste: x|y
    zx=0; nx=1; zy=0; ny=1; f=0; no=1; #10;
    $display("x|y: out=%b (esperado: %b), zr=%b, ng=%b", out, x|y, zr, ng);
    # 10 $finish;
    end

    // Monitora os sinais
    initial begin
    $monitor("t=%03d: \tx=%d,y=%d,zx=%d,nx=%d,zy=%d,ny=%d,f=%d,no=%d,out=%d,zr=%d,ng=%d\n",$time,x,y,zx,nx,zy,ny,f, no,out, zr, ng);
    end

endmodule
