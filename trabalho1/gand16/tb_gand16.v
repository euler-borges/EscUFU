// modulos usados
`include "gand16.v"

module tb_gand16;

  // inputs
  reg [15:0] in_a;
  reg [15:0] in_b;
  // outputs
  wire [15:0] out_y;

  // Instancia da UUT (Unit Under Test)
  gand16 uut (.ina(in_a), .inb(in_b), .out(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate gand16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_gand16);

    # 0 in_a = 16'h0000; in_b = 16'h0000;
    # 10 in_a = 16'hFFFF; in_b = 16'hFFFF;
    # 10 in_a = 16'hAAAA; in_b = 16'hBBBB;
    # 10 in_a = 16'h0001; in_b = 16'h0001;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,y=%d\n",$time,in_a,in_b,out_y);
  end

endmodule
