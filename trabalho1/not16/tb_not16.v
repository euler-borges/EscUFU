// modulos usados
`include "not16.v"

module tb_not16;
  
  // inputs
  reg [15:0] in_a;
  // outputs
  wire [15:0] out_y;

  // Instancia da UUT (Unit Under Test)
  not16g uut (.a(in_a), .y(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate not16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_not16);

    # 0 in_a = 16'h0000;
    # 10 in_a = 16'hFFFF;
    # 10 in_a = 16'h1234;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,y=%d\n",$time,in_a,out_y);
  end

endmodule
