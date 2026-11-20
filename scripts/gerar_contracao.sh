#!/bin/bash

# Ficheiro com os dados de treino
ORIGINAL="dados/treino/corpus_treino.txt"

# Ficheiro onde serão guardadas as abreviaturas
RESULTADO="resultados/abreviaturas_contracao.txt"

# Verificar se o ficheiro de treino existe
if [ ! -f "$ORIGINAL" ]; then
    echo "Erro: ficheiro de treino não encontrado!"
    exit 1
fi

# Criar a pasta de resultados, caso ainda não exista
mkdir -p resultados

# Gerar as abreviaturas através da remoção das vogais
python3 - "$ORIGINAL" "$RESULTADO" <<'PYTHON'

import sys
import re

# Receber os caminhos dos ficheiros
ficheiro_original = sys.argv[1]
ficheiro_resultado = sys.argv[2]

# Ler o texto de treino
with open(ficheiro_original, "r", encoding="utf-8") as ficheiro:
    texto = ficheiro.read()

# Identificar as palavras do texto
palavras = re.findall(r"[^\W\d_]+", texto, flags=re.UNICODE)

# Criar um conjunto para evitar palavras repetidas
palavras_unicas = sorted(set(palavras), key=str.casefold)

# Definir as vogais que serão removidas
vogais = "aeiouáéíóúàèìòùâêîôûãõAEIOUÁÉÍÓÚÀÈÌÒÙÂÊÎÔÛÃÕ"

# Gerar o dicionário de abreviaturas
with open(ficheiro_resultado, "w", encoding="utf-8") as ficheiro:
    for palavra in palavras_unicas:
        abreviatura = "".join(
            letra for letra in palavra if letra not in vogais
        )

        ficheiro.write(abreviatura + "\t" + palavra + "\n")

# Apresentar os resultados
print("Geração de abreviaturas concluída!")
print("Palavras identificadas:", len(palavras))
print("Palavras únicas:", len(palavras_unicas))
print("Ficheiro criado:", ficheiro_resultado)

PYTHON

