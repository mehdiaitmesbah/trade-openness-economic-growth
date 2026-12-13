* Ouverture commerciale et croissance. Exécuter depuis la racine du dépôt.
clear all
set more off
use "data/Data.dta", clear

*Declaration du pannel
xtset idcoun year


*Statistique descriptives 
summarize *

* Graphique de l'évolution temporelle (moyenne annuelle)
preserve
collapse (mean) growth trade, by(year)
twoway (line growth year, sort yaxis(1)) ///
       (line trade year, sort yaxis(2)), ///
    ytitle("Croissance économique (% PIB réel)", axis(1)) ///
    ytitle("Ouverture commerciale (% du PIB)", axis(2)) ///
    title("Évolution moyenne de growth et trade (2000-2023)") ///
	legend(order(1 "growth" 2 "trade"))

restore

*corrélation	
pwcorr growth trade  , star(0.05)
twoway (scatter growth trade) (lfit growth trade)

*Distribution de la variable d'interet
histogram trade, percent normal title("Distribution de la variable Trade")
histogram logtrade, percent normal title("Distribution de la variable logtrade")


************************ Effet aleatoire ***************************************
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year , re robust
* LM test de Breusch-Pagan après estimation RE classique
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year, re
xttest0

*************** Effet fixe *****************************************************
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year , fe robust

*************** test de hausman *********************************
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year , re 
eststo re
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year , fe 
eststo fe

hausman fe re


*********************** Variable Instrumentale *********************************

*Creation de la variable d'interet retardée
gen L_logtrade  = L.logtrade


ivreg2 growth (logtrade = contiguity L_logtrade) credit tax_ex_sc polity loggdppc i.idcoun i.year, first robust

********************************** Test statistique IV *************************
*Test d'endogéneité
ivregress 2sls growth (logtrade = contiguity L_logtrade) credit tax_ex_sc polity loggdppc i.idcoun i.year, first vce(robust)
estat endogenous

ivreg2 growth (logtrade = contiguity L_logtrade) credit tax_ex_sc polity loggdppc i.idcoun i.year, first robust
*Kleibergen-Paap LM stat(pvalue)
di e(idp)
*Kleibergen-Paap F stat
di e(widstat)
*Exogéneité des instruments Hansen
di e(jp)


********************** Reproduction du tableau 1 *******************************
* 1. Colonne (1) : RE (xtreg, re robust)
eststo clear
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year , re robust
eststo col1_re

* 2. Colonne (2) : FE (xtreg, fe robust)
xtreg growth logtrade loggdppc polity credit tax_ex_sc i.year , fe robust
eststo col2_fe

* 3. Colonne (3) : IV (robust) + FE pays et année via dummies
ivreg2 growth (logtrade = contiguity L_logtrade) credit tax_ex_sc polity loggdppc i.idcoun i.year, robust
* Statistiques retournées par ivreg2 et échantillon de la colonne (3)
tempvar iv_sample
gen byte `iv_sample' = e(sample)
estadd scalar KP_LM = e(idp)
estadd scalar KP_F = e(widstat)
estadd scalar Hansen = e(jp)
eststo col3_iv

* Première étape sur le même échantillon que la colonne (3)
reg logtrade contiguity L_logtrade credit tax_ex_sc polity loggdppc i.idcoun i.year if `iv_sample', vce(robust)
eststo col4_first

* 6.construction du tableau 1
esttab col1_re col2_fe col3_iv col4_first ///
using "Tableau1.rtf", replace ///
title("Tableau 1 : Effet de l'ouverture commerciale sur la croissance économique dans les pays en développement") ///
b(%9.3f) se(%9.3f) ///
star(* 0.10 ** 0.05 *** 0.01) ///
label compress ///
keep(logtrade loggdppc polity credit tax_ex_sc L_logtrade contiguity _cons) ///
order(logtrade loggdppc polity credit tax_ex_sc L_logtrade contiguity _cons) ///
mtitles("Random effects" "Fixed effects" "IV estimates" "IV first-stage equation") ///
stats(N r2 KP_LM KP_F Hansen, ///
labels("Obs." "R-squared" ///
"Kleibergen-Paap LM (p-value)" ///
"Kleibergen-Paap F-stat" ///
"Hansen (p-value)")) ///
varlabels( ///
logtrade    "Logtrade" ///
loggdppc    "Loggdppc" ///
polity      "Polity " ///
credit      " credit" ///
tax_ex_sc   "tax_ex_sc" ///
L_logtrade  "L.logtrade" ///
contiguity  "Contiguity" ///
_cons       "Cons" ///
)

