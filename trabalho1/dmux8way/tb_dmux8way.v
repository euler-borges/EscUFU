// modulos usados
`include "dmux8way.v"

module tb_dmux8way;
  
  // inputs
  reg in_a;
  reg [2:0] sel;
  // outputs
  wire out_a;
  wire out_b;
  wire out_c;
  wire out_d;
  wire out_e;
  wire out_f;
  wire out_g;
  wire out_h;

  // Instancia da UUT (Unit Under Test)
  dmux8way uut (.in(in_a), .sel(sel), .outa(out_a), .outb(out_b), .outc(out_c), .outd(out_d), .oute(out_e), .outf(out_f), .outg(out_g), .outh(out_h));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate dmux8way");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_dmux8way);

    # 0 in_a = 1'b1; sel = 3'b000;
    # 10 sel = 3'b001;
    # 10 sel = 3'b010;
    # 10 sel = 3'b011;
    # 10 sel = 3'b100;
    # 10 sel = 3'b101;
    # 10 sel = 3'b110;
    # 10 sel = 3'b111;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,c=%d,d=%d,e=%d,f=%d,g=%d,h=%d\n",$time,in_a,out_a,out_b,out_c,out_d,out_e,out_f,out_g,out_h);
  end

endmodule
