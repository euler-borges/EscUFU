`ifndef GNOT_V
`define GNOT_V
// NOT gate
module gnot(input wire in, output wire out);
    
    assign out = ~in;

endmodule
`endif