# Comparando distribuição por grupo

library(tidyverse)
library(ggplot2)

starwars

#Bloxplot - bigode
starwars %>%
  ggplot(aes(x = gender, y = height)) +
  geom_boxplot()

# Violin plot (gráfico de violino)
starwars %>%
  ggplot(aes(x = gender, y = height)) +
  geom_violin()

# Pontos
starwars %>%
  ggplot(aes(x = gender, y = height)) +
  geom_point()

# Pontos sem sobreposição (espaçado)
starwars %>%
  ggplot(aes(x = gender, y = height)) +
  geom_jitter(width = 0.2)
