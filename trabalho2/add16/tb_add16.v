// modulos usados
`include "add16.v"

module tb_add16;
  
  // inputs
  reg [15:0] in_a;
  reg [15:0] in_b;
  // outputs
  wire [15:0] out_sum;

  // Instancia da UUT (Unit Under Test)
  add16 uut (.ina(in_a), .inb(in_b), .out(out_sum));
  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate add16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_add16);

    # 0 in_a = 16'h0; in_b = 16'h0;
    # 10 in_a = 16'hFFFF; in_b = 16'hFFFF;
    # 10 in_a = 16'h0; in_b = 16'hFFFF;
    # 10 in_a = 16'hFFFF; in_b = 16'h1;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%h,b=%h,sum=%h\n",$time,in_a,in_b,out_sum);
  end

endmodule
