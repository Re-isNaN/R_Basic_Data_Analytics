# Será apresentados gráficos de distribuição
# Utilizará o Data Set de personagens do Star Wars
# Medidas de altura e sexo para traçar os gráficos

library(tidyverse)

View(starwars)

#=======================================================
# Histograma simples (altura por número de personagens)
#=====================================================

ggplot(
  data = starwars,
  aes(x = height)
) + geom_histogram()

# divide em intervalos de altura (eixo x)
# por número de personagens (eixo y)


# ====================================================
# Gráfico de densidade
# ======================================================
# altura por proporção de personagens e sexo por cor
# a área sob o gráfico representa a frequência relativa daquele intervalo de altura (estatística)
ggplot(
  data = starwars,
  aes(x = height, color = sex)
) + geom_density()


# ====================================================
# Gráfico de densidade com legendas
# ======================================================
ggplot(
  data = starwars,
  aes(x = height, color = sex)
) + 
  geom_density() +
  labs(
    title = "Distribuição de altura por sexo",
    subtitle = "Conjunto de dados Star Wars",
    x = "Altura (cm)",
    y = "Densidade",
    color = "Sexo",
    caption = "Nota de rodapé",
  )