#!/bin/bash

# Caminhos dos ficheiros
ORIGINAL="dados/original/frasesPublico10000.txt"
TREINO="dados/treino/corpus_treino.txt"
TESTE="dados/teste/corpus_teste.txt"

# Verificar se o corpus original existe
if [ ! -f "$ORIGINAL" ]; then
    echo "Erro: ficheiro original não encontrado!"
    exit 1
fi

# Criar os conjuntos de treino e teste
python3 - "$ORIGINAL" "$TREINO" "$TESTE" <<'PYTHON'

import sys
import random
import re

# Receber os caminhos dos ficheiros
ficheiro_original = sys.argv[1]
ficheiro_treino = sys.argv[2]
ficheiro_teste = sys.argv[3]

# Ler o corpus original
with open(ficheiro_original, "r", encoding="utf-8") as ficheiro:
    texto = ficheiro.read()

# Separar o texto em parágrafos
paragrafos = re.split(r'\n\s*\n', texto.strip())

# Remover elementos vazios
paragrafos = [p.strip() for p in paragrafos if p.strip()]

# Criar uma semente fixa para garantir a reprodução
gerador = random.Random(42)

# Baralhar os parágrafos
gerador.shuffle(paragrafos)

# Calcular a quantidade de parágrafos para treino
total = len(paragrafos)
quantidade_treino = int(total * 0.80)

# Dividir os parágrafos
dados_treino = paragrafos[:quantidade_treino]
dados_teste = paragrafos[quantidade_treino:]

# Guardar os dados de treino
with open(ficheiro_treino, "w", encoding="utf-8") as ficheiro:
    ficheiro.write("\n\n".join(dados_treino) + "\n")

# Guardar os dados de teste
with open(ficheiro_teste, "w", encoding="utf-8") as ficheiro:
    ficheiro.write("\n\n".join(dados_teste) + "\n")

# Apresentar os resultados
print("Divisão do corpus concluída!")
print("Total de parágrafos:", total)
print("Parágrafos de treino:", len(dados_treino))
print("Parágrafos de teste:", len(dados_teste))

PYTHON
