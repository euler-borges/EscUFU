#!/bin/bash
# compila o design e o testbench, gerando um arquivo de design().vvp)
iverilog -o design.vvp tb_reg16_struct.v

# Verifica a saída do design
vvp design.vvp

# Invoca o GTKWave para visualizar as ondas
gtkwave signals.vcd
