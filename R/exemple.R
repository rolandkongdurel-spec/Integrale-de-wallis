library(intwallis)
cat("\n--- Application Concrete : Calcul de Puissance d'Antenne ---\n")

# Scenario d'ingenierie: On considere une antenne hypothesee dont
# le diagramme de rayonnement suit la forme (sin(angle))^n.
# Le calcul de l'energie totale ou moyenne implique l'integrale de Wallis Wn.

# Definition de la puissance theorique totale du signal (normalisee)
Puissance_totale_theorique <- pi / 2

# Cas 1: n = 2
# Imaginez une antenne avec un diagramme de rayonnement (sin(angle))^2.
n_faible_directivite <- 2
Wn_faible <- calcul_wallis(n_faible_directivite)

# La puissance moyenne sur le quadrant est Wn / (pi/2) * Puissance_totale
Puissance_moyenne_faible <- (Wn_faible / (pi / 2))

cat(sprintf("Pour une antenne n=%d, le facteur de puissance moyenne est : %.4f\n",
            n_faible_directivite, Puissance_moyenne_faible))


# Cas 2: n = 10 (Antenne a haute directivite, faisceau etroit)
# L'energie est plus concentree, la puissance moyenne sur tout le quadrant diminue.
n_forte_directivite <- 10
Wn_forte <- calcul_wallis(n_forte_directivite)

Puissance_moyenne_forte <- (Wn_forte / (pi / 2))

cat(sprintf("Pour une antenne n=%d (plus directive), le facteur de puissance moyenne est : %.4f\n",
            n_forte_directivite, Puissance_moyenne_forte))


