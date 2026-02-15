#!/bin/bash
# Compila e executa o testbench da CPU
iverilog -o design.vvp tb_cpu.v
vvp design.vvp
gtkwave signals.vcd
