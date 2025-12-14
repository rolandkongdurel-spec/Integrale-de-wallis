# R code dans le fichier R/calcul_wallis.R

#' Calculer l'intégrale de Wallis pour un entier n
#'
#' Cette fonction calcule la valeur de l'intégrale de Wallis, définie comme
#' Wn = integral de 0 a pi/2 de (sin(x))^n dx.
#'
#' @param n Un entier non negatif.
#' @return La valeur de l'integrale de Wallis Wn.
#' @examples
#' calcul_wallis(0) # Devrait retourner pi/2
#' calcul_wallis(1) # Devrait retourner 1
#' calcul_wallis(2) # Devrait retourner pi/4
#' @export
calcul_wallis <- function(n) {
  if (n < 0) {
    stop("n doit etre un entier non negatif.")
  }
  if (n == 0) {
    return(pi / 2)
  }
  if (n == 1) {
    return(1)
  }

  # Utilisation de la relation de recurrence: Wn = (n-1)/n * Wn-2
  # pour n >= 2

  if (n %% 2 == 0) {
    # n pair
    resultat <- pi / 2
    for (i in seq(n, 2, by = -2)) {
      resultat <- resultat * (i - 1) / i
    }
  } else {
    # n impair
    resultat <- 1
    for (i in seq(n, 3, by = -2)) {
      resultat <- resultat * (i - 1) / i
    }
  }
  return(resultat)
}
