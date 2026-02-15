#!/usr/bin/env python3
import sys

# -----------------------------
# Tabelas da linguagem Hack
# -----------------------------

TABELA_DESTINO = {
    "":   "000",
    "M":  "001",
    "D":  "010",
    "MD": "011",
    "A":  "100",
    "AM": "101",
    "AD": "110",
    "AMD":"111"
}

TABELA_SALTO = {
    "":    "000",
    "JGT": "001",
    "JEQ": "010",
    "JGE": "011",
    "JLT": "100",
    "JNE": "101",
    "JLE": "110",
    "JMP": "111"
}

TABELA_COMP = {
    "0":"0101010","1":"0111111","-1":"0111010",
    "D":"0001100","A":"0110000","M":"1110000",
    "!D":"0001101","!A":"0110001","!M":"1110001",
    "-D":"0001111","-A":"0110011","-M":"1110011",
    "D+1":"0011111","A+1":"0110111","M+1":"1110111",
    "D-1":"0001110","A-1":"0110010","M-1":"1110010",
    "D+A":"0000010","D+M":"1000010",
    "D-A":"0010011","D-M":"1010011",
    "A-D":"0000111","M-D":"1000111",
    "D&A":"0000000","D&M":"1000000",
    "D|A":"0010101","D|M":"1010101"
}

# -----------------------------
# Tabela de símbolos
# -----------------------------

TABELA_SIMBOLOS = {
    "SP":0, "LCL":1, "ARG":2, "THIS":3, "THAT":4,
    "SCREEN":16384, "KBD":24576
}

for i in range(16):
    TABELA_SIMBOLOS[f"R{i}"] = i

# -----------------------------
# Funções auxiliares
# -----------------------------

def limpar_linha(linha):
    """Remove comentários e espaços em branco."""
    linha = linha.split("//")[0]
    return linha.strip()


def eh_rotulo(linha):
    """Verifica se a linha representa um rótulo."""
    return linha.startswith("(") and linha.endswith(")")


def analisar_instrucao_c(linha):
    """
    Divide uma instrução C em destino, computação e salto.
    Formato: destino=comp;salto (todos opcionais)
    """
    destino, comp, salto = "", linha, ""

    if "=" in linha:
        destino, comp = linha.split("=")

    if ";" in comp:
        comp, salto = comp.split(";")

    return destino, comp, salto

# -----------------------------
# Montador principal
# -----------------------------

def montar(arquivo_entrada, arquivo_saida):
    with open(arquivo_entrada, "r") as arquivo:
        linhas_brutas = arquivo.readlines()

    # Primeira passagem: registrar rótulos
    instrucoes = []
    endereco_rom = 0

    for linha in linhas_brutas:
        linha = limpar_linha(linha)
        if not linha:
            continue

        if eh_rotulo(linha):
            rotulo = linha[1:-1]
            if rotulo not in TABELA_SIMBOLOS:
                TABELA_SIMBOLOS[rotulo] = endereco_rom
        else:
            instrucoes.append(linha)
            endereco_rom += 1

    # Segunda passagem: tradução para binário
    proximo_endereco_variavel = 16
    codigo_binario = []

    for linha in instrucoes:
        # Instrução A
        if linha.startswith("@"):
            simbolo = linha[1:]

            if simbolo.isdigit():
                endereco = int(simbolo)
            else:
                if simbolo not in TABELA_SIMBOLOS:
                    TABELA_SIMBOLOS[simbolo] = proximo_endereco_variavel
                    proximo_endereco_variavel += 1
                endereco = TABELA_SIMBOLOS[simbolo]

            codigo_binario.append(format(endereco, "016b"))

        # Instrução C
        else:
            destino, comp, salto = analisar_instrucao_c(linha)

            if comp not in TABELA_COMP:
                raise ValueError(f"Campo comp inválido: {comp}")

            instrucao = (
                "111" +
                TABELA_COMP[comp] +
                TABELA_DESTINO.get(destino, "000") +
                TABELA_SALTO.get(salto, "000")
            )

            codigo_binario.append(instrucao)

    # Escrita do arquivo de saída
    with open(arquivo_saida, "w") as arquivo:
        for linha in codigo_binario:
            arquivo.write(linha + "\n")

# -----------------------------
# Execução via terminal
# -----------------------------

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Uso: python assembler.py programa.asm programa.bin")
        sys.exit(1)

    montar(sys.argv[1], sys.argv[2])
    print("Montagem concluída com sucesso.")
