library(shiny)
library(bslib)

ui <- page_fluid(

  theme = bs_theme(version = 5, bootswatch = "minty"),
  # Application title
  titlePanel("Relative frequency approach to Probability"),

  # Input text boxes
  sidebarLayout(
    sidebarPanel(
      textInput("elements", "Set elements (separated by commas)", value = "man,woman"),
      textInput("item", "Element to compute probability (one of the above)","woman"),
      numericInput("size", label = "Sample size from one to", 100),
      numericInput("seed", label = "Seed", 1)
    ),

    # Show a plot of the simulated samplings
    mainPanel(
      plotOutput("simPlot")
    )
  )
)

server <- function(input, output, session) {
  output$simPlot <- renderPlot({
    # generate vector of probabilities
    thisSet <- unlist(strsplit(input$elements, ","))
    x <- seq(1, input$size, 1)
    set.seed(input$seed)
    thisSample <- sapply(x, function(x){
      sum(sample(thisSet, x, replace = TRUE) == input$item)/x
    })
    plot(x, thisSample, type = "l", col = "steelblue", lwd = 1,
         xlab = "Sample size",
         ylab = paste0("Probability of ", input$item),
         main = "Simulation of probability as relative frequency",
         ylim = c(0,1))
    abline(h=1/length(thisSet), col = "red4", lwd = 2)
    text(input$size/2, 0.9, paste0("Last Probability: ", rev(thisSample)[1]))
  
  })
}

shinyApp(ui, server)