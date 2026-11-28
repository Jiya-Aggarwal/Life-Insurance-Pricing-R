# Mortality Data

mort <- read.table('mortality_data_AM92.txt',header=T)
head(mort)

# 1. Premium Calculation

calculate_premium <- function(
    age,
    term,
    sum_assured,
    interest,
    mortality_table){
  
  qx <- mortality_table$qx[
    mortality_table$Age>=age &
      mortality_table$Age<age+term
  ]
  
  px <- 1-qx
  
  surv <- c(1,cumprod(px))[1:term]
  
  death_prob <- surv*qx
  
  v <- 1/(1+interest)
  
  years <- 1:term
  
  epv_benefit <- sum(
    sum_assured*
      death_prob*
      v^years
  )
  
  epv_premium <- sum(
    surv*
      v^(0:(term-1))
  )
  
  premium <- epv_benefit/
    epv_premium
  
  return(premium)
  
}
 
test <- calculate_premium(35,20,1000000,0.05,mort)
# $1405.044


# 2. Premium vs Age

library(dplyr)

ages <- 20:70

results_age <- data.frame(
  Age = ages,
  Premium = sapply(
    ages,
    function(x)
      calculate_premium(
        age = x,
        term = 20,
        sum_assured = 1000000,
        interest = 0.05,
        mortality_table = mort
      )
  )
)

library(ggplot2)

ggplot(results_age,
       aes(x = Age,
          y = Premium )) +
  geom_line(linewidth = 1,
             colour = 'blue') +
  labs(
    title = 'Premium by Entry Age',
    x = 'Age',
    y = 'Annual Premium'
    ) +
  theme_minimal()

# premium rise sharply after about age 50


# 3. Premium vs Term

terms <- seq(5,30,5)

results_term <- data.frame(
  Term = terms,
  Premium = sapply(
    terms,
    function(t)
      calculate_premium(
        age = 35,
        term = t,
        sum_assured = 1000000,
        interest = 0.05,
        mortality_table = mort
      )
  )
)

ggplot(results_term,
       aes(x = Term,
           y = Premium )) +
  geom_line(linewidth = 1,
            colour = 'red') +
  labs(
    title = 'Premium by Term',
    x = 'Term',
    y = 'Annual Premium'
  ) +
  theme_minimal()

# Premium increases with term


# 4. Interest Rate Sensitivity

rates <- seq(0.02,0.08,0.01)

results_rate <- data.frame(
  Rate = rates,
  Premium = sapply(
    rates,
    function(r)
      calculate_premium(
        age = 35,
        term = 20,
        sum_assured = 1000000,
        interest = r,
        mortality_table = mort
    )
  )
)

ggplot(results_rate,
       aes(x = Rate,
           y = Premium )) +
  geom_line(linewidth = 1,
            colour = 'green') +
  labs(
    title = 'Premium by Interest Rate',
    x = 'Interest Rate',
    y = 'Annual Premium'
  ) +
  theme_minimal()

# Premium decreases sharply with increasing interest rates.


# 5. Mortality Stress test

mort_stress <- mort

mort_stress$qx <- mort_stress$qx * 1.2

base <- calculate_premium(
  35,20,1000000,0.05,mort
)

stress <- calculate_premium(
  35,20,1000000,0.05,mort_stress
)

stress_df <- data.frame(
  Scenario = c(
    'Base',
    'Mortality + 20%'
  ),
  Premium = c(
    base,
    stress
  )
) 

ggplot(
  stress_df,
  aes(
    Scenario,
    Premium,
    fill = Scenario
  )
) + 
  geom_col()

# Premium increases with mortality rates

