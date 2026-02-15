#!/bin/bash
# Compila e executa o testbench da Memory
iverilog -o design.vvp tb_memory.v
vvp design.vvp
gtkwave signals.vcd