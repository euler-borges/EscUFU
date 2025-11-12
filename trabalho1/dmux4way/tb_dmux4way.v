// modulos usados
`include "dmux4way.v"

module tb_dmux4way;
  
  // inputs
  reg in_a;
  reg [1:0] sel;
  // outputs
  wire out_y;
  wire out_z;
  wire out_w;
  wire out_v;

  // Instancia da UUT (Unit Under Test)
  dmux4way uut (.in(in_a), .sel(sel), .outa(out_y), .outb(out_z), .outc(out_w), .outd(out_v));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate dmux4way");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_dmux4way);

    # 0 in_a = 1'b1; sel = 2'b00;
    # 10 sel = 2'b01;
    # 10 sel = 2'b10;
    # 10 sel = 2'b11;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,y=%d,z=%d,w=%d,v=%d\n",$time,in_a,out_y,out_z,out_w,out_v);
  end

endmodule
