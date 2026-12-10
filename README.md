# Trabalho Prático – Sistemas Operativos

## Desenvolvimento e Avaliação de Abreviaturas para o Sistema Eugénio

**Curso:** Licenciatura em Engenharia Informática  
**Unidade Curricular:** Sistemas Operativos  
**Ano letivo:** 2026/2027

## 1. Introdução

Este projeto tem como objetivo desenvolver e avaliar diferentes estratégias de geração automática de abreviaturas, tendo como referência o sistema Eugénio.

O trabalho procura analisar de que forma a utilização de abreviaturas pode reduzir o número de caracteres necessários durante a escrita.

Foram implementadas três abordagens:
- Contração;
- Truncagem;
- Estratégia livre (prefixo e última letra).

## 2. Objetivos

- Dividir o corpus em conjuntos de treino e teste, utilizando uma proporção de 80% e 20%.
- Implementar três estratégias de geração de abreviaturas.
- Criar ficheiros de texto com os dicionários de abreviaturas.
- Simular a utilização das abreviaturas num conjunto de teste.
- Comparar os resultados obtidos através de diferentes métricas.

## 3. Estrutura do projeto

```text
Trabalho_SO/
│
├── dados/
│   ├── original/
│   │   └── frasesPublico10000.txt
│   ├── treino/
│   │   └── corpus_treino.txt
│   └── teste/
│       └── corpus_teste.txt
│
├── scripts/
│   ├── dividir_corpus.sh
│   ├── gerar_contracao.sh
│   ├── gerar_truncagem.sh
│   ├── gerar_metodo3.sh
│   └── simular_escrita.sh
│
├── resultados/
│   ├── abreviaturas_contracao.txt
│   ├── abreviaturas_truncagem.txt
│   ├── abreviaturas_metodo3.txt
│   └── simulacao_resultados.txt
│
├── relatorio/
│
└── README.md
```

## 4. Descrição dos scripts

### 4.1. Divisão do corpus
**Ficheiro:** `dividir_corpus.sh`

Realiza a divisão do corpus original em dois conjuntos:
- 80% para treino;
- 20% para teste.

A divisão utiliza uma semente fixa para garantir a reprodutibilidade dos resultados.

### 4.2. Abordagem 1 – Contração
**Ficheiro:** `gerar_contracao.sh`

Gera abreviaturas através da remoção das vogais das palavras.

### 4.3. Abordagem 2 – Truncagem
**Ficheiro:** `gerar_truncagem.sh`

Gera abreviaturas através da identificação do prefixo mínimo necessário para distinguir cada palavra das restantes.

### 4.4. Abordagem 3 – Estratégia livre
**Ficheiro:** `gerar_metodo3.sh`

Utiliza uma estratégia baseada na combinação de um prefixo da palavra com a sua última letra, aumentando o prefixo quando necessário para evitar colisões.

### 4.5. Simulação de escrita
**Ficheiro:** `simular_escrita.sh`

Simula a utilização dos três dicionários no corpus de teste e calcula:
- Número de palavras substituídas;
- Número de caracteres originais;
- Número de caracteres após substituição;
- Percentagem de poupança de caracteres.

## 5. Resultados experimentais

Os resultados obtidos na simulação foram:

| Método | Palavras substituídas | Caracteres após substituição | Poupança |
|---|---:|---:|---:|
| Contração | 16155 | 79003 | 31,36% |
| Truncagem | 4271 | 109919 | 4,50% |
| Estratégia livre | 2156 | 115102 | 0,00% |

A abordagem de contração apresentou a maior poupança de caracteres, enquanto a estratégia livre apresentou uma redução praticamente nula.

## 6. Como executar o projeto

Executar os comandos a partir da pasta principal do projeto.

### Passo 1 – Entrar na pasta

```bash
cd ~/Trabalho_SO
```

### Passo 2 – Dar permissões de execução

```bash
chmod +x scripts/*.sh
```

### Passo 3 – Dividir o corpus

```bash
./scripts/dividir_corpus.sh
```

### Passo 4 – Gerar as abreviaturas

```bash
./scripts/gerar_contracao.sh
./scripts/gerar_truncagem.sh
./scripts/gerar_metodo3.sh
```

### Passo 5 – Executar a simulação

```bash
./scripts/simular_escrita.sh
```

Os resultados são guardados na pasta `resultados/`.

## 7. Tecnologias utilizadas

- Ubuntu Linux;
- Bash;
- Python 3;
- Git;
- GitHub.

## 8. Repositório GitHub

O código-fonte e os ficheiros do projeto estão disponíveis em:

https://github.com/Maira720/Trabalho_SO

## 9. Conclusão

O projeto permitiu implementar e comparar três estratégias de geração automática de abreviaturas. Os resultados demonstraram diferenças significativas entre os métodos, destacando-se a contração como a abordagem que proporcionou a maior redução do número de caracteres.
