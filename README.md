# Ouverture commerciale et croissance économique dans les pays en développement

**Mehdi Aït-Mesbah, Leo Bessette, N’zarassé Ahossan et Meryam Attif**  
Master 2 Économie appliquée · Université Paris Cité · 2025–2026

Les années où un pays échange davantage avec le reste du monde sont-elles aussi des années de croissance plus forte ? Nous étudions cette relation sous Stata pour **89 pays en développement entre 2000 et 2023**. L’ouverture commerciale est la somme des exportations et des importations rapportée au PIB. La croissance correspond à la variation annuelle du PIB réel.

![Croissance moyenne du PIB réel sur l’axe gauche et ouverture commerciale moyenne sur l’axe droit, de 2000 à 2023](figures/evolution-annuelle.webp)

*Chaque courbe représente une moyenne annuelle sur les valeurs disponibles. Les deux axes ont des échelles différentes.*

## Résultats

La corrélation brute entre croissance et ouverture est positive et faible (*r* = 0,0915). Pour distinguer les différences entre pays des évolutions au sein d’un même pays, nous comparons plusieurs modèles. Les chiffres ci-dessous proviennent du tableau du rapport.

| Modèle | Coefficient du logarithme de l’ouverture | Erreur standard | Observations pays-année |
| --- | ---: | ---: | ---: |
| Effets aléatoires | 1,242 | 0,562 | 1 403 |
| Effets fixes pays et année | 2,345 | 0,890 | 1 403 |
| Variables instrumentales avec effets fixes pays et année | 3,028 | 0,816 | 1 342 |

Dans le modèle à effets fixes, une hausse relative de 1 % de l’ouverture commerciale est associée à environ **0,023 point de pourcentage** de croissance annuelle supplémentaire, à variables de contrôle constantes. Les contrôles portent sur le PIB par habitant, le crédit au secteur privé, la fiscalité et le niveau de démocratie.

Pour examiner la causalité inverse, nous instrumentons l’ouverture par sa valeur retardée et par l’ouverture moyenne des pays voisins. Le test de Hansen rejette les restrictions de suridentification au seuil de 5 % (*p* = 0,024). La validité des instruments reste donc en question et l’interprétation causale du coefficient demeure incertaine.

## Consulter le projet

- [Rapport collectif (PDF, 20 pages)](docs/rapport.pdf)
- [Analyse économétrique sous Stata](scripts/analyse.do)
- [Données attendues](data/README.md)

## Relancer l’analyse

La base de travail **Data.dta** est nécessaire pour recalculer les résultats. Elle est absente des fichiers disponibles pour ce dépôt. Le rapport et la figure présentent les résultats de l’étude d’origine.

1. Placer la base dans le dossier `data/`.
2. Dans Stata, sélectionner la racine du dépôt comme répertoire de travail.
3. Installer une fois les extensions suivantes, puis lancer le script.

```stata
ssc install estout
ssc install ranktest
ssc install ivreg2
do scripts/analyse.do
```

Le script affiche les graphiques et les tests, puis écrit le tableau des estimations dans `Tableau1.rtf` à la racine. La version fournie conserve le panel après le calcul des moyennes annuelles et extrait les diagnostics directement après l’estimation instrumentale. Elle a été relue sans nouvelle exécution sous Stata.
