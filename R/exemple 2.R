cat("\n--- Demonstration de l'approximation de Pi ---\n")

n_max <- 100
produit_wallis <- 1

for (k in 1:(n_max/2)) {
  num <- (2 * k) * (2 * k)
  den <- (2 * k - 1) * (2 * k + 1)
  produit_wallis <- produit_wallis * (num / den)
}

pi_approx <- 2 * produit_wallis

cat(sprintf("Approximation de Pi apres %d termes : %.6f\n", n_max, pi_approx))
cat(sprintf("Valeur reelle de Pi : %.6f\n", pi))
