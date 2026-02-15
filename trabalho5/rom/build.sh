#!/bin/bash
# Compila e executa o testbench da ROM 32K
iverilog -o design.vvp tb_rom32k.v
vvp design.vvp
gtkwave signals.vcd