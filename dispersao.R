# Será apresentados gráficos de dispersão com intervalo de confiança
# Utilizará o Data Set de personagens do Star Wars
# Medidas de altura e peso para traçar os gráficos

library(tidyverse)

View(starwars)

#=======================================
# Gráfico de dispersão simples (pontos)
#=======================================
ggplot(
  data = starwars,
  aes(
    x = height,
    y = mass,
  )
) + 
  # coloca os pontos no gráfico - plotar
  geom_point()


#=======================================
# Filtrar os extremos (outliers)
#=======================================
ggplot(
  # Cria um subconjunto com dados filtrados (massa < 1000)
  data = subset(filter(starwars, mass < 1000)),
  aes(
    x = height,
    y = mass,
  ),
) + 
  geom_point()

# OU por meio de um pipe

starwars %>% 
  filter(mass < 1000) %>%
  ggplot(
    aes(x = height,y = mass)
  ) + 
    geom_point()


#=================================================
# Traçar uma linha de tendência -> Modelo Linear (method = "lm")
#=================================================
starwars %>% 
  filter(mass < 1000) %>%
  ggplot(aes(x = height,y = mass)) + 
  geom_point() +
  geom_smooth(method = "lm")


#=================================================
# Traçar uma linha de tendência -> Modelo Polinominal (method = "loess")
#=================================================
starwars %>% 
  filter(mass < 1000) %>%
  ggplot(aes(x = height,y = mass)) + 
  geom_point() +
  geom_smooth(method = "loess")


#=================================================
# Dividir por sexo em cores
#=================================================
starwars %>% 
  filter(mass < 1000) %>%
  ggplot(aes(x = height,y = mass, color = sex)) + 
  geom_point() + 
  geom_smooth(method = "lm")


#=================================================
# Dividir por sexo em cores
#=================================================
starwars %>% 
  filter(mass < 1000) %>%
  ggplot(aes(x = height,y = mass, color = sex)) + 
  geom_point() + 
  geom_smooth(method = "lm")


#=================================================
# Traçar linhas horizontal e vertical no gráfico
#=================================================
starwars %>% 
  filter(mass < 1000) %>%
  ggplot(aes(x = height, y = mass, color = sex)) + 
  geom_point() + 
  geom_smooth(method = "lm") +
  # função que traça linha horizontal na posição 80, e tracejada normal
  geom_hline(yintercept = 80, linetype = "dashed") +
  # função que traça linha vertical na posição 120, pontilhada e vermelha
  geom_vline(xintercept = 120, linetype = "dotted", color = "red")
  
