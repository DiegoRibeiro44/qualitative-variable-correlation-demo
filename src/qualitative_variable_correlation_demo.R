source("packages.R")

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)

base <- readxl::read_excel(file.path("data", "raw", "descriptive_statistics_tables.xlsx"), sheet = "Tabela 1.1")
names(base) <- tolower(gsub("_+", "_", gsub("[^[:alnum:]]+", "_", iconv(names(base), to = "ASCII//TRANSLIT"))))

numeric_base <- data.frame(
  salario = base$salario,
  numero_filhos = base$n_de_filhos,
  idade = base$idade
)

correlation_matrix <- cor(numeric_base, use = "complete.obs")
write.csv(correlation_matrix, file.path("outputs", "numeric_correlation_matrix.csv"))

png(file.path("outputs", "numeric_corrplot.png"), width = 1200, height = 800)
corrplot::corrplot(correlation_matrix, method = "number", diag = FALSE)
dev.off()

cat("Correlacao aplicada apenas nas variaveis numericas. Saidas em outputs/.\n")
