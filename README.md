# Qualitative Variable Correlation Demo

Projeto demonstrativo em **R** sobre o uso correto de correlação quando a base mistura variáveis qualitativas e quantitativas.

## Problema resolvido

Evitar interpretações erradas ao mostrar que a correlação deve ser aplicada apenas a variáveis quantitativas (ou devidamente codificadas), e não a categóricas.

## O que o script entrega

- seleção apenas das colunas numéricas (salário, número de filhos, idade);
- matriz de correlação válida somente com essas variáveis;
- visualização compacta (corrplot) para inspeção.

## Stack

- R (>= 4.0)
- readxl
- corrplot

## Estrutura

```text
qualitative-variable-correlation-demo/
├── README.md
├── packages.R
├── data/
│   └── raw/
│       └── descriptive_statistics_tables.xlsx   # base tabular (aba "Tabela 1.1")
├── outputs/
└── src/
    └── qualitative_variable_correlation_demo.R
```

## Dados

A base (`data/raw/descriptive_statistics_tables.xlsx`, aba `Tabela 1.1`) acompanha o projeto e é versionada. Ela mistura variáveis categóricas e numéricas — o script isola as numéricas de propósito, para ilustrar a boa prática.

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/qualitative_variable_correlation_demo.R
```

O `packages.R` instala automaticamente os pacotes necessários (`readxl`, `corrplot`) a partir do CRAN.

## Resultado esperado

Arquivos gerados em `outputs/`:

- `numeric_correlation_matrix.csv` — matriz de correlação apenas com variáveis numéricas;
- `numeric_corrplot.png` — visualização da matriz.
