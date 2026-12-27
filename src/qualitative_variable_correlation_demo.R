source("packages.R")

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)

# Normaliza nomes de colunas da mesma forma em qualquer SO e locale. Nao usa
# iconv(..., "ASCII//TRANSLIT"), cujo resultado muda com a plataforma (o sinal
# ordinal de "N\u00ba" vira "o" no Linux, por exemplo). Aqui ele e descartado.
normalize_names <- function(x) {
  accented <- paste0(
    "\u00e1\u00e0\u00e2\u00e3\u00e4\u00e9\u00e8\u00ea\u00eb\u00ed\u00ec\u00ee\u00ef",
    "\u00f3\u00f2\u00f4\u00f5\u00f6\u00fa\u00f9\u00fb\u00fc\u00e7\u00f1",
    "\u00c1\u00c0\u00c2\u00c3\u00c4\u00c9\u00c8\u00ca\u00cb\u00cd\u00cc\u00ce\u00cf",
    "\u00d3\u00d2\u00d4\u00d5\u00d6\u00da\u00d9\u00db\u00dc\u00c7\u00d1"
  )
  plain <- "aaaaaeeeeiiiiooooouuuucnAAAAAEEEEIIIIOOOOOUUUUCN"

  x <- chartr(accented, plain, enc2utf8(x))
  for (sign in c("\u00ba", "\u00aa", "\u00b0")) x <- gsub(sign, "", x, fixed = TRUE)
  x <- gsub("[^A-Za-z0-9]+", "_", x)
  x <- chartr(paste(LETTERS, collapse = ""), paste(letters, collapse = ""), x)
  gsub("^_|_$", "", x)
}

check_columns <- function(data, expected) {
  missing_columns <- setdiff(expected, names(data))
  if (length(missing_columns) > 0) {
    stop(
      "Colunas esperadas ausentes na planilha: ", paste(missing_columns, collapse = ", "),
      ". Colunas encontradas: ", paste(names(data), collapse = ", "), ".",
      call. = FALSE
    )
  }
}

base <- readxl::read_excel(file.path("data", "raw", "descriptive_statistics_tables.xlsx"), sheet = "Tabela 1.1")
names(base) <- normalize_names(names(base))
check_columns(base, c("salario", "n_de_filhos", "idade"))

numeric_base <- data.frame(
  salario = base$salario,
  numero_filhos = base$n_de_filhos,
  idade = base$idade
)

# complete.obs descarta linhas com qualquer NA. numero_filhos so existe para os
# casados, entao todos os coeficientes usam 20 das 36 linhas.
correlation_matrix <- cor(numeric_base, use = "complete.obs")
write.csv(correlation_matrix, file.path("outputs", "numeric_correlation_matrix.csv"))

png(file.path("outputs", "numeric_corrplot.png"), width = 1200, height = 800)
corrplot::corrplot(correlation_matrix, method = "number", diag = FALSE)
dev.off()

cat("Correlacao aplicada apenas nas variaveis numericas. Saidas em outputs/.\n")
