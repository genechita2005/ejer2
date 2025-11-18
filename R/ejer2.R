library(ggplot2)

grafico_barras <- function(datos, titulo = "Gráfico de Barras", color_barras = "green") {

  df <- data.frame(
    valor = datos
  )

  ggplot(df, aes(x = factor(valor))) +
    geom_bar(fill = color_barras, color = "black") +
    labs(title = titulo,
         x = "Valores",
         y = "Frecuencia") +
    theme_minimal()
}

numeros <- c(2, 3, 3, 5, 2, 2, 4, 5, 5, 5, 3, 4, 4)

grafico_barras(numeros, "Frecuencia de Valores en el Vector", color_barras = "green")


