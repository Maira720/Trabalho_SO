#!/bin/bash

# Ficheiro com os dados de treino
ORIGINAL="dados/treino/corpus_treino.txt"

# Ficheiro onde serão guardadas as abreviaturas
RESULTADO="resultados/abreviaturas_truncagem.txt"

# Verificar se o ficheiro de treino existe
if [ ! -f "$ORIGINAL" ]; then
    echo "Erro: ficheiro de treino não encontrado!"
    exit 1
fi

# Criar a pasta de resultados, caso ainda não exista
mkdir -p resultados

# Gerar as abreviaturas através da truncagem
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

# Criar o dicionário de abreviaturas
with open(ficheiro_resultado, "w", encoding="utf-8") as ficheiro:

    for grupo in sorted(grupos.values(), key=lambda g: g[0].casefold()):

        # Utilizar a palavra em minúsculas para calcular o prefixo
        palavra_base = grupo[0].casefold()

        # Procurar o prefixo mais curto que não seja
        # prefixo de outra palavra diferente
        tamanho = 1

        while tamanho < len(palavra_base):
            prefixo = palavra_base[:tamanho]

            existe_conflito = any(
                outra != palavra_base
                and outra.startswith(prefixo)
                for outra in grupos
            )

            if not existe_conflito:
                break

            tamanho += 1

        abreviatura = palavra_base[:tamanho]

        # Guardar uma linha por cada forma original
        for palavra in grupo:
            ficheiro.write(
                abreviatura + "\t" + palavra + "\n"
            )

# Apresentar os resultados
print("Geração de abreviaturas por truncagem concluída!")
print("Palavras identificadas:", len(palavras))
print("Palavras únicas:", len(palavras_unicas))
print("Ficheiro criado:", ficheiro_resultado)

PYTHON
