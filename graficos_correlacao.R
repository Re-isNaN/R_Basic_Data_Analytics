# Gráficos de correlação

library(tidyverse)
library(ggplot2)

# Dados usados
# Modelos de carros antigos, métricas e consumo
mtcars
?mtcars

# ==================================
# Gráfico de dispersão entr duas variáveis
# y = milhas por galão (mpg)
# x = peso do carro (wt)
# ==================================
mtcars %>%
  ggplot(aes(x = wt, y = mpg)) +
  geom_point()


# ==================================
# Correlação
# r = 1 -> diretamente proporcional
# r = 0 -> sem correlação
# r = -1 -> inversamente proporcional
# ==================================
cor(mtcars$wt, mtcars$mpg)

# Correlação de várias variáveis: matriz de correlações
# entre todas as variáveis do data set
cor(mtcars)

# limitar a 2 dígitos decimais
round(cor(mtcars), digits = 2)

# ==================================
# Trabalhar com ggcorrplot
# ==================================
install.packages("ggcorrplot")

library(ggcorrplot)

# Correlações em variável
correls = cor(mtcars)


# ==================================
# Colocar a matriz em gráfico com o pacote
# ==================================
ggcorrplot(
  correls
)

# ==================================
# Círculo com raios diferentes, melhor visualização
# ==================================
ggcorrplot(
  correls,
  method = "circle"
)

# ==================================
# Ordenação do gráfico (multivariável)
# ==================================
ggcorrplot(
  correls,
  hc.order = TRUE
)

# ==================================
# Não duplicar (matriz simétrica)
# ==================================
ggcorrplot(
  correls,
  hc.order = TRUE,
  type = "lower"
)

# ==================================
# Label, número da correlação
# ==================================
ggcorrplot(
  correls,
  hc.order = TRUE,
  type = "lower",
  lab = TRUE,
  lab_size = 2.5
)


# ==================================
# Package GGaly
# mais ferramentas de visualização para correlação
# ==================================
install.packages("GGally")

library(GGally)

mtcars %>%
  select(mpg, disp, hp, wt) %>% # selecionou colunas para visualizaçãO
  ggpairs()
