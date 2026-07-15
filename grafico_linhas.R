# Gráfico de linhas

library(tidyverse)
library(ggplot2)

# Dados utilizados
# Séries temporaris de dados econômicos dos EUA
economics
?economics


# ========================================
# Gráfico de linhas simples
# x = date (data)
# y = unemploy (desempregados, em milhar)
# ========================================
economics %>%
  ggplot(aes(x = date, y = unemploy)) +
  geom_line()


# ========================================
# Adicionar linha de tendência
# ========================================
economics %>%
  ggplot(aes(x = date, y = unemploy)) +
  geom_line() +
  geom_smooth()


# ========================================
# Limitar o gráfico entre datas
# ========================================
economics %>%
  ggplot(aes(x = date, y = unemploy)) +
  geom_line() +
  scale_x_date(
    # limits é um vetor que limita o ínicio (primeira data) e o fim (segunda data)
    # as.Date converte em data uma string YYYY-MM-DD
    limits = c(as.Date("1990-01-01"), as.Date("2000-01-01")) 
      )


# ========================================
# Outro conjunto de dados
# gapminder -> dados demográficos de países
# ========================================
install.packages("gapminder")

library(gapminder)
gapminder
?gapminder


# ========================================
# Filtrar dados do Brazil
# ========================================
gapminder %>%
  filter(country == "Brazil")

# ========================================
# Gráfico de linhas dados do Brasil
# x -> year (ano)
# y -> pop (população) 
# ========================================
gapminder %>%
  filter(country == "Brazil") %>%
  ggplot(aes(x = year, y = pop)) +
  geom_line()

# ========================================
# Adicionar pontos de registros
# ========================================
gapminder %>%
  filter(country == "Brazil") %>%
  ggplot(aes(x = year, y = pop)) +
  geom_line() +
  geom_point()


# ========================================
# Gráfico de múltiplas linhas
# ========================================
gapminder %>%
  filter(country %in% c("Brazil", "Uruguay", "Argentina")) %>%
  ggplot(aes(x = year, y = pop, color = country)) +
  geom_line() +
  geom_point()



