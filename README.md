# Qualitative Variable Correlation Demo

Projeto demonstrativo em **R** sobre qual medida de associação usar quando a base mistura variáveis qualitativas e quantitativas: correlação de Pearson entre as numéricas e V de Cramér entre as qualitativas.

## Problema resolvido

Evitar interpretações erradas ao mostrar que a correlação de Pearson se aplica a variáveis quantitativas, e não a categorias nominais. Apesar do nome do repositório, a "correlação" calculada aqui é só entre as numéricas; para as qualitativas o script mede associação, com o V de Cramér. Pares mistos (uma qualitativa e uma numérica) não são analisados.

## O que o script entrega

- matriz de correlação de Pearson das colunas numéricas (salário, número de filhos, idade);
- visualização compacta (corrplot) dessa matriz;
- V de Cramér para cada par de qualitativas (estado civil, grau de instrução, região de procedência).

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

A base (`data/raw/descriptive_statistics_tables.xlsx`, aba `Tabela 1.1`) acompanha o projeto e é versionada. Ela tem 36 linhas e mistura variáveis categóricas e numéricas, tratadas separadamente pelo script. Se faltar alguma coluna esperada, a execução para com uma mensagem clara.

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/qualitative_variable_correlation_demo.R
```

O `packages.R` instala automaticamente os pacotes necessários (`readxl`, `corrplot`) a partir do CRAN.

## Resultado esperado

Arquivos gerados em `outputs/`:

- `numeric_correlation_matrix.csv` — matriz de correlação apenas com variáveis numéricas;
- `numeric_corrplot.png` — visualização da matriz;
- `qualitative_cramers_v.csv` — V de Cramér por par, com `n`, p-valor do qui-quadrado e menor frequência esperada.

## Limites de interpretação

- **A matriz de correlação usa só 20 das 36 linhas.** O número de filhos está vazio para todos os
  16 solteiros, e o script descarta linhas incompletas. Os coeficientes descrevem, portanto, os
  casados. Isso muda resultados: salário × idade dá 0,48 nesses 20 casos e 0,36 nas 36 linhas.
- **O V de Cramér é só descritivo nesta amostra.** Os três pares têm V entre 0,10 e 0,26 e p-valor
  acima de 0,29, ou seja, não há evidência de associação. Além disso, todos têm frequência esperada
  abaixo de 5 em alguma célula, o que torna o p-valor aproximado, e em amostras pequenas o V tende
  a ser superestimado (não há correção de viés).
- O V trata as categorias como nominais: a ordem do grau de instrução é ignorada.
- Correlação e associação não indicam causa.

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
