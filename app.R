mort <- read.table('mortality_data_AM92.txt',header=T)

install.packages('shiny')
library(shiny)
library(ggplot2)
library(dplyr)

ui <- fluidPage(
  
  titlePanel(
    "Life Insurance Premium Calculator"
  ),
  
  sidebarLayout(
    
    sidebarPanel(
      
      numericInput(
        "age",
        "Age",
        value = 35,
        min = 20,
        max = 80
      ),
      
      numericInput(
        "term",
        "Term",
        value = 20
      ),
      
      numericInput(
        "sum_assured",
        "Sum Assured",
        value = 1000000
      ),
      
      numericInput(
        "interest",
        "Interest Rate",
        value = 0.05,
        step = 0.01
      )
      
    ),
    
    mainPanel(
      
      tabsetPanel(
        
        tabPanel(
          "Pricing",
          textOutput("premium")
        ),
        
        tabPanel(
          "Premium vs Age",
          plotOutput("age_plot")
        ),
        
        tabPanel(
          "Premium vs Term",
          plotOutput("term_plot")
        ),
        
        tabPanel(
          "Stress Testing",
          plotOutput("stress_plot")
        )
      )
    )
  )
)

mort_stress <- mort

mort_stress$qx <- mort$qx*1.2

server <- function(input, output) {

  output$premium <- renderText({
    
    premium <- calculate_premium(
      age = input$age,
      term = input$term,
      sum_assured = input$sum_assured,
      interest = input$interest,
      mortality_table = mort
    )
    
    paste(
      "Annual Premium = ₹",
      round(premium,2)
    )
    
  })
  
  output$age_plot <- renderPlot({
    
    ages <- 20:70
    
    premiums <- sapply(
      ages,
      function(x)
        calculate_premium(
          age = x,
          term = input$term,
          sum_assured = input$sum_assured,
          interest = input$interest,
          mortality_table = mort
        )
    )
    
    df <- data.frame(
      Age = ages,
      Premium = premiums
    )
    
    ggplot(
      df,
      aes(Age,Premium)
    ) +
      geom_line() +
      theme_minimal() +
      ggtitle("Premium vs Age")
    
  })
  
  output$term_plot <- renderPlot({
    
    terms <- seq(5,30,5)
    
    premiums <- sapply(
      terms,
      function(t)
        calculate_premium(
          age = input$age,
          term = t,
          sum_assured = input$sum_assured,
          interest = input$interest,
          mortality_table = mort
        )
    )
    
    df <- data.frame(
      Term = terms,
      Premium = premiums
    )
    
    ggplot(
      df,
      aes(Term,Premium)
    ) +
      geom_line() +
      theme_minimal() +
      ggtitle("Premium vs Term")
    
  })
  
  
  output$stress_plot <- renderPlot({
    
    base <- calculate_premium(
      input$age,
      input$term,
      input$sum_assured,
      input$interest,
      mort
    )
    
    stress <- calculate_premium(
      input$age,
      input$term,
      input$sum_assured,
      input$interest,
      mort_stress
    )
    
    df <- data.frame(
      Scenario =
        c("Base",
          "Mortality +20%"),
      Premium =
        c(base,
          stress)
    )
    
    ggplot(
      df,
      aes(
        Scenario,
        Premium,
        fill=Scenario
      )
    ) +
      geom_col()
  })
  
}
  
  
shinyApp(
  ui = ui,
  server = server
)
  
  