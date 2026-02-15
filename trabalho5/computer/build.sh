#!/bin/bash
# Monta os programas de teste usando o assembler
echo "Montando programas de teste..."
python3 ../../trabalho6/assembler.py ../../trabalho6/add.asm add.bin
python3 ../../trabalho6/assembler.py ../../trabalho4/mul.asm mul.bin

# Compila e executa o testbench do Computer
echo "Compilando..."
iverilog -o design.vvp tb_computer.v

echo "Executando simulação..."
vvp design.vvp

echo "Visualizando resultados..."
gtkwave signals.vcd
