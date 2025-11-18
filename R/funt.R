library(shiny)
library(dplyr)
library(ggplot2)
#library(miGraficosR)

# Ejemplo de datos
datos <- data.frame(
  sexo = sample(c("Hombre", "Mujer"), 100, replace = TRUE),
  ciudad = sample(c("Quito", "Guayaquil", "Cuenca"), 100, replace = TRUE),
  departamento = sample(c("Ventas", "TI", "RRHH"), 100, replace = TRUE)
)

ui <- fluidPage(
  titlePanel("Gráfico sexo - ciudad - departamento"),
  selectInput(
    "variable",
    "Seleccione una variable categórica:",
    choices = c("sexo", "ciudad", "departamento")
  ),

  plotOutput("grafico1"),
  plotOutput("graficoPastel")
)

server <- function(input, output, session) {
  output$grafico1 <- renderPlot({
    grafico_sexo_ciudad_depto(datos)
  })

  output$graficoPastel <- renderPlot({
    grafico_pastel(datos, input$variable)
  })

}

shinyApp(ui, server)
