// modulos usados
`include "gnot16.v"

module tb_gnot16;

  // inputs
  reg [15:0] in_a;
  // outputs
  wire [15:0] out_y;

  // Instancia da UUT (Unit Under Test)
  gnot16 uut (.ina(in_a), .out(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate gnot16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_gnot16);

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
