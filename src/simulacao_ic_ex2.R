output_dir <- file.path("outputs")
processed_dir <- file.path("data", "processed")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(processed_dir, showWarnings = FALSE, recursive = TRUE)

set.seed(123)
n <- 100
sigma <- sqrt(36)
z_value <- qnorm(0.95, mean = 0, sd = 1)
replications <- 150
true_mean <- 25

# Executa a simulacao e registra a media amostral e o intervalo de cada repeticao.
sample_means <- numeric(replications)
lower_limits <- numeric(replications)
upper_limits <- numeric(replications)

for (i in seq_len(replications)) {
  sample_values <- rnorm(n, mean = true_mean, sd = sigma)
  sample_means[[i]] <- mean(sample_values)
  lower_limits[[i]] <- sample_means[[i]] - (z_value * (sigma / sqrt(n)))
  upper_limits[[i]] <- sample_means[[i]] + (z_value * (sigma / sqrt(n)))
}

base_ex2 <- data.frame(
  sample_id = seq_len(replications),
  sample_mean = sample_means,
  lower_limit = lower_limits,
  upper_limit = upper_limits,
  contains_true_mean = lower_limits <= true_mean & upper_limits >= true_mean
)

# Mantem uma versao tabular simples para analise posterior ou exportacao.
write.csv(base_ex2, file.path(processed_dir, "base_ex2.csv"), row.names = FALSE)

if (requireNamespace("openxlsx", quietly = TRUE)) {
  openxlsx::write.xlsx(base_ex2, file.path(processed_dir, "base_ex2.xlsx"))
}

coverage_count <- sum(base_ex2$contains_true_mean)
coverage_percent <- (coverage_count / replications) * 100

# O grafico usa cor para diferenciar intervalos que cobrem ou nao a media real.
png(file.path(output_dir, "graf_ex2.png"), width = 1200, height = 700)
plot(base_ex2$sample_id, base_ex2$sample_mean,
     ylim = range(c(base_ex2$lower_limit, base_ex2$upper_limit)),
     pch = 19, col = ifelse(base_ex2$contains_true_mean, "darkgreen", "firebrick"),
     xlab = "Amostra", ylab = "Intervalo de confianca",
     main = "Exercicio 2: intervalos de confianca de 90%")
segments(base_ex2$sample_id, base_ex2$lower_limit,
         base_ex2$sample_id, base_ex2$upper_limit,
         col = ifelse(base_ex2$contains_true_mean, "darkgreen", "firebrick"))
abline(h = true_mean, col = "navy", lwd = 2, lty = 2)
dev.off()

summary_lines <- c(
  "Projeto: Simulacao de Intervalos de Confianca Ex2",
  paste("Media verdadeira:", true_mean),
  paste("Amostras simuladas:", replications),
  paste("Intervalos que contem a media:", coverage_count),
  paste("Cobertura percentual:", round(coverage_percent, 2), "%")
)

# Resume o resultado final em texto para consulta rapida no repositorio.
writeLines(summary_lines, file.path(output_dir, "resumo_ex2.txt"))
message("Arquivos gerados em: ", normalizePath(output_dir, winslash = "/"))
