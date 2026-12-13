# Base de travail

Le fichier attendu est `data/Data.dta`. Une ligne représente un pays pour une année. Le couple `idcoun`, `year` identifie une observation.

| Variables attendues | Contenu |
| --- | --- |
| idcoun, year | Identifiant du pays et année |
| growth | Croissance annuelle du PIB réel (%) |
| trade, logtrade | Ouverture commerciale (% du PIB) et logarithme |
| loggdppc | Logarithme du PIB par habitant |
| polity | Indicateur de démocratie |
| credit | Crédit au secteur privé (% du PIB) |
| tax_ex_sc | Recettes fiscales hors contributions sociales (% du PIB) |
| contiguity | Ouverture commerciale moyenne des pays voisins |

Le script construit la valeur retardée de logtrade après la déclaration du panel. La base source n’est pas incluse.
