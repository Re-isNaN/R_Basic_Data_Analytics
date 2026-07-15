# Barras de Erro/Desvio

library(tidyverse)
library(ggplot2)

starwars


# =======================================
# Preparação dos dados
# Calcular o desvio padrão entre gêneros
# ========================================
medias = starwars %>%
  # filtra tudo que não é número
  filter(!is.na(height)) %>%
  group_by(gender) %>%
  summarise(
    # media
    media = mean(height),
    
    # limite superior é a média + desvio padrao (sd)
    limite_superior = mean(height) + sd(height),
    
    # limite inferior é a média - desvio padrao (sd)
    limite_inferior = mean(height) - sd(height),
  )

# =======================================
# Gráfico de barras com as médias
# ========================================
medias %>%
  ggplot((aes(x = gender, y = media))) +
  geom_bar(stat = "identity") +
  # monta as barras de erros/devios
  geom_errorbar(aes(ymin = limite_inferior, ymax = limite_superior), width = 0.4)

# =======================================
# Ponto + Barra de erros
# ========================================
medias %>%
  ggplot((aes(x = gender, y = media))) +
  geom_pointrange(aes(ymin = limite_inferior, ymax = limite_superior))

# =======================================
# Dados de exemplo
# ========================================
dados = data.frame(
  # vetores com propriedades do data frame
  metricas = c("m1", "m2", "m3", "m4", "m5"),
  limite_inferior = c(-3.5, -2.5, 1, 4, 8),
  limite_superior = c(1, 1.5, 3, 7, 10),
  significativo = c("não", "não", "sim", "sim", "sim")
)
dados

# =======================================
# Gráfico com base nos dados
# ========================================
dados %>%
  ggplot(aes(x = metricas, color = significativo)) +
  geom_errorbar(aes(ymin = limite_inferior, ymax = limite_superior), width = 0.4)
