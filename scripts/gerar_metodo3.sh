#!/bin/bash

# Ficheiro com os dados de treino
ORIGINAL="dados/treino/corpus_treino.txt"

# Ficheiro onde serão guardadas as abreviaturas
RESULTADO="resultados/abreviaturas_metodo3.txt"

# Verificar se o ficheiro de treino existe
if [ ! -f "$ORIGINAL" ]; then
    echo "Erro: ficheiro de treino não encontrado!"
    exit 1
fi

# Criar a pasta de resultados, caso ainda não exista
mkdir -p resultados

# Gerar as abreviaturas através da estratégia livre
python3 - "$ORIGINAL" "$RESULTADO" <<'PYTHON'

import sys
import re
from collections import defaultdict

# Receber os caminhos dos ficheiros
ficheiro_original = sys.argv[1]
ficheiro_resultado = sys.argv[2]

# Ler o texto de treino
with open(ficheiro_original, "r", encoding="utf-8") as ficheiro:
    texto = ficheiro.read()

# Identificar as palavras do texto
palavras = re.findall(r"[^\W\d_]+", texto, flags=re.UNICODE)

# Criar uma lista de palavras únicas
palavras_unicas = sorted(
    set(palavras),
    key=str.casefold
)

# Agrupar palavras que diferem apenas em maiúsculas/minúsculas
grupos = defaultdict(list)

for palavra in palavras_unicas:
    grupos[palavra.casefold()].append(palavra)

# Obter as palavras sem repetições de maiúsculas/minúsculas
palavras_base = sorted(grupos.keys())

# Criar abreviaturas com prefixo e sufixo
tamanho_prefixo = 2

while True:

    abreviaturas = {}

    for palavra in palavras_base:

        # Para palavras curtas, manter a palavra completa
        if len(palavra) <= tamanho_prefixo + 1:
            abreviatura = palavra

        else:
            # Manter o início e a última letra
            abreviatura = (
                palavra[:tamanho_prefixo] + palavra[-1]
            )

        abreviaturas[palavra] = abreviatura

    # Verificar se existem abreviaturas repetidas
    valores = list(abreviaturas.values())

    if len(valores) == len(set(valores)):
        break

    # Aumentar o prefixo até eliminar os conflitos
    tamanho_prefixo += 1

# Guardar os resultados no ficheiro
with open(ficheiro_resultado, "w", encoding="utf-8") as ficheiro:

    for palavra in palavras_base:

        abreviatura = abreviaturas[palavra]

        for palavra_original in grupos[palavra]:

            ficheiro.write(
                abreviatura + "\t" + palavra_original + "\n"
            )

# Apresentar os resultados
print("Geração de abreviaturas pelo método 3 concluída!")
print("Palavras identificadas:", len(palavras))
print("Palavras únicas:", len(palavras_unicas))
print("Prefixo utilizado:", tamanho_prefixo, "letras")
print("Ficheiro criado:", ficheiro_resultado)

PYTHON

