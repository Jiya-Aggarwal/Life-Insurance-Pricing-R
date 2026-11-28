# ==========================
# Validation Tests
# ==========================

mort <- read.table('mortality_data_AM92.txt',header=T)

cat("Starting validation tests...\n\n")

premium <- calculate_premium(
  age = 35,
  term = 20,
  sum_assured = 1000000,
  interest = 0.05,
  mortality_table = mort
)

stopifnot(premium > 0)

cat("PASS: Premium is positive\n")

p30 <- calculate_premium(
  30,20,1000000,0.05,mort
)

p50 <- calculate_premium(
  50,20,1000000,0.05,mort
)

stopifnot(p50 > p30)

cat("PASS: Premium increases with age\n")

p10 <- calculate_premium(
  35,10,1000000,0.05,mort
)

p20 <- calculate_premium(
  35,20,1000000,0.05,mort
)

stopifnot(p20 > p10)

cat("PASS: Premium increases with term\n")

p2 <- calculate_premium(
  35,20,1000000,0.02,mort
)

p8 <- calculate_premium(
  35,20,1000000,0.08,mort
)

stopifnot(p2 > p8)

cat("PASS: Premium decreases with interest rate\n")

p1 <- calculate_premium(
  35,20,1000000,0.05,mort
)

p2 <- calculate_premium(
  35,20,2000000,0.05,mort
)

ratio <- p2/p1

stopifnot(abs(ratio - 2) < 0.05)

cat("PASS: Premium scales with sum assured\n")

mort_stress <- mort

mort_stress$qx <- mort$qx * 1.20

base <- calculate_premium(
  35,20,1000000,0.05,mort
)

stressed <- calculate_premium(
  35,20,1000000,0.05,mort_stress
)

stopifnot(stressed > base)

cat("PASS: Mortality stress increases premium\n")

stopifnot(all(mort$qx >= 0))
stopifnot(all(mort$qx <= 1))

cat("PASS: Mortality rates valid\n")

cat("\n")
cat("=========================\n")
cat("ALL TESTS PASSED\n")
cat("=========================\n")