grafico_sexo_ciudad_depto <- function(data) {
  data %>%
    ggplot(aes(x = ciudad, fill = sexo)) +
    geom_bar(position = "dodge") +
    facet_wrap(~ departamento) +
    labs(
      title = "Distribución de sexo por ciudad y departamento",
      x = "Ciudad",
      y = "Frecuencia",
      fill = "Sexo"
    ) +
    theme_minimal(base_size = 14)
}

grafico_pastel <- function(data, variable) {

  data %>%
    count(.data[[variable]]) %>%
    ggplot(aes(x = "", y = n, fill = .data[[variable]])) +
    geom_col(width = 1, color = "white") +
    coord_polar(theta = "y") +
    labs(
      fill = variable,
      title = paste("Gráfico de pastel para", variable)
    ) +
    theme_void() +
    theme(
      plot.title = element_text(hjust = 0.5, size = 16, face = "bold")
    )
}
