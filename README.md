# Life Insurance Premium Calculator

An interactive actuarial pricing application developed in R and Shiny to estimate life insurance premiums using mortality tables and present value techniques.

## Project Overview

This project applies actuarial concepts from CM1 to calculate life insurance premiums based on:

- Age
- Policy term
- Sum assured
- Interest rate
- Mortality assumptions

The application uses mortality rates to estimate the expected present value of future claims and determines the premium required using the equivalence principle.

---

## Features

✅ Interactive premium calculator

✅ Premium vs Age analysis

✅ Premium vs Policy Term analysis

✅ Mortality stress testing (+20% mortality scenario)

✅ Dynamic visualisations using ggplot2

✅ Parameter-driven actuarial pricing model

---

## Dashboard Components

### Pricing

Calculate premiums dynamically based on user inputs.

### Premium vs Age

Visualises the relationship between age and premium level.

### Premium vs Policy Term

Shows how extended policy coverage impacts pricing.

### Stress Testing

Compares:

- Base mortality assumptions
- Mortality increased by 20%

This helps assess premium sensitivity to adverse mortality experience.

---

## Technologies Used

- R
- Shiny
- ggplot2
- Actuarial Mathematics (CM1 concepts)

---

## Project Structure

```text
Pricing_model.R
app.R
mortality_data_AM92.txt
validation_tests.R
README.md
```

---

## Example Insights

- Premiums increase with age due to higher mortality risk.
- Longer policy terms generally lead to higher premiums.
- Higher mortality assumptions increase expected claim costs.
- Interest rates significantly influence present values and premium levels.

---

## Future Enhancements

- Expense loadings
- Profit margins
- Separate male/female mortality assumptions
- Whole life insurance pricing
- Monte Carlo simulation of mortality risk
- Asset-liability management scenarios

---

## Author

Jiya Aggarwal

Aspiring Actuary | IFoA Student | R Programming | Insurance Analytics

[Pricing_Model_demo.zip](https://github.com/user-attachments/files/35552130/Pricing_Model_demo.zip)



