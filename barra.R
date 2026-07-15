# Gráficos de Barras/Colunas

# Nesse exemplo, serão criados gráficos de barras e 
# colunas usando contagem de personagens e cores de olhos

library(tidyverse)
library(ggplot2)

starwars

# Primeira etapa: Resumir os dados
# Contagem de personagens por cor de olho

starwars %>% 
  group_by(eye_color) %>%
  summarise(
    contagem = n()
  )

# ==================================
# Fazer gráfico de barras
# ==================================

starwars %>% 
  group_by(eye_color) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot(aes(x = eye_color, y = contagem)) +
  # parâmetro stat usa a função identidade (matemática) que
  # retorna o valor de entrada, ou seja, montará o gráfico
  # igual a tabela montada anteriormente.
  # No caso de contagem, entrou 10, retorna 10.
  geom_bar(stat = "identity")


# ==================================
# Inverte a direção das barras
# ==================================
starwars %>% 
  group_by(eye_color) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot(aes(x = eye_color, y = contagem)) +
  geom_bar(stat = "identity") + 
  # o gráfico se apresenta na horizontal, melhor visualização
  coord_flip()

# ==================================
# Melhorar estética: fill, color e alpha
# ==================================
starwars %>% 
  group_by(eye_color) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot(aes(x = eye_color, y = contagem)) +
  geom_bar(
    stat = "identity", 
    # a cor interna das barras azul
    fill = "blue",
    # a borda vermelha
    color = "red",
    # cor interna mais transparente
    alpha = 0.3,
    ) + 
  coord_flip()

# ==================================
# Adicionar rótulos: contagem em cada gráfico
# ==================================
starwars %>% 
  group_by(eye_color) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot(
    # label se refere a qual parâmetro deve ser rotulado 
    aes(x = eye_color, y = contagem, label = contagem)
  ) +
  geom_bar(stat = "identity") + 
  # necessário para adicionar o rótulo
  # size se refere ao tamanho da fonte
  geom_label(size = 3, alpha = 0.6) +
  coord_flip()

# ==================================
# Agrupar por sexo
# ==================================
starwars %>% 
  # para agrupar deve estar no group by
  group_by(eye_color, sex) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot( 
    # fill -> cor de fundo baseado na proporção por sexo
    aes(x = eye_color, y = contagem, fill = sex)
  ) +
  geom_bar(stat = "identity") + 
  coord_flip()

# ==================================
# Filtrar pelas maiores ocorrências "brown", "blue", "black", "yellow"
# ==================================
starwars %>% 
  filter(eye_color %in% c("brown", "blue", "black", "yellow")) %>%
  group_by(eye_color, sex) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot( 
    aes(x = eye_color, y = contagem, fill = sex)
  ) +
  geom_bar(stat = "identity")
# retirado o coord flip, não necessita no caso boa leitura vertical

# ==================================
# Mudar estilo
# grupos lado a lado e não na mesma barra
# ==================================
starwars %>% 
  filter(eye_color %in% c("brown", "blue", "black", "yellow")) %>%
  group_by(eye_color, sex) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot( 
    aes(x = eye_color, y = contagem, fill = sex)
  ) +
  # adiciona a propriedade position = "dodge' que separa os grupos lado a lado
  geom_bar(stat = "identity", position = "dodge")


# ==================================
# Adicionar labels
# ==================================
starwars %>% 
  # c() cria um vetor
  filter(eye_color %in% c("brown", "blue", "black", "yellow")) %>%
  group_by(eye_color, sex) %>%
  summarise(
    contagem = n()
  ) %>% 
  ggplot( 
    aes(x = eye_color, y = contagem, fill = sex, label = contagem)
  ) +
  geom_bar(stat = "identity", position = "dodge") +
  # adiciona o deslocamento manual para seguir o "dodge"
  geom_label(position = position_dodge(width = 1), alpha = 0.5)


# ==================================
# Ordenação do gráfico
# média da altura por cor de olho
# ==================================
starwars %>% 
  group_by(eye_color) %>%
  summarise(
    media_altura = mean(height, na.rm = TRUE)
  ) %>% 
  ggplot( 
    aes(
        # reorder para ordenar o eixo x
        # +: crescente, -: decresente
        x = reorder(eye_color, -media_altura), 
        y = media_altura
      )
  ) +
  geom_bar(stat = "identity")


# ==================================
# Temas, estilização do gráfico
# ==================================
starwars %>% 
  group_by(eye_color) %>%
  summarise(
    media_altura = mean(height, na.rm = TRUE)
  ) %>% 
  ggplot( 
    aes(
      x = reorder(eye_color, -media_altura), 
      y = media_altura
    )
  ) +
  geom_bar(stat = "identity") +
  # tema claro 
  # base_size: tamanho das fontes dos eixos
  # base_family: tipo (serif, sans, mono, ou <nome da fonte>) das fontes dos eixos
  theme_light(base_size = 8, base_family = "mono")

#
# ==================================
# Proporção com Gráfico de barras
# ==================================
#

# formatar dados, número de personagens por gênero
genero = starwars %>%
  group_by(gender) %>%
  summarise(n = n())

# Gráfico comum
genero %>%
  ggplot(aes(x = gender, y = n, fill = gender)) +
  geom_bar(stat = "identity") +
  coord_flip()

# Gráfico com proporção
genero %>%
  # cria uma categoria vazia para x
  ggplot(aes(x = "", y = n, fill = gender, label = n)) +
  geom_bar(stat = "identity", width = 0.3) +
  coord_flip() +
  # position stack para adicionar em fila e no centro (0.5) de cada categoria
  geom_label(position = position_stack(vjust = 0.5)) +
  # theme_void tira as linhas eixos do gráfico (deixa mais limpo)
  theme_void()

# Gráfico de pizza (não recomendado)
genero %>%
  ggplot(aes(x = "", y = n, fill = gender, label = n)) +
  geom_bar(stat = "identity") +
  # coordenadas polares (forma o gráfico de piza)
  coord_polar(theta = "y", start = 0) +
  theme_void() +
  geom_label(position = position_stack(vjust = 0.5))
