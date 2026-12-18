# Vidéos courtes et stress perçu chez les étudiants

![R](https://img.shields.io/badge/R-analyse-276DC3?logo=r&logoColor=white)
![N](https://img.shields.io/badge/N-52-555)
![Projet](https://img.shields.io/badge/L2_Psychologie-2025-555)

Les étudiants qui regardent beaucoup de vidéos courtes (TikTok, Reels, Shorts) se sentent-ils plus stressés ?

<p align="center">
  <img src="figures/stress_visionnage_age.png" width="760" alt="Nuages de points du stress perçu selon le temps de visionnage de vidéos courtes et selon l'âge">
</p>

**En bref.** Aucune association entre le temps de visionnage et le stress perçu (ρ = 0,08 ; p = .56). En analyse exploratoire, le stress diminue avec l'âge (r = −0,32 ; p = .02). Étude transversale : ces résultats ne disent rien du sens de la relation.

> Projet de L2 Psychologie (UE *Démarche de recherche : Application 1*, Université de Bordeaux), réalisé en groupe de cinq. J'ai mené l'analyse sous R et rédigé le rapport. Note : 14,75/20.

## Méthodes

| | |
|---|---|
| **Plan** | Étude corrélationnelle transversale, questionnaire en ligne (Framaforms) |
| **Participants** | 55 réponses ; 52 retenues après le critère d'âge (18–25 ans) ; 84,6 % de femmes |
| **Exposition** | Temps quotidien de visionnage de vidéos courtes, déclaré en heures (question ouverte) |
| **Critère** | Perceived Stress Scale (PSS-14, Cohen et al., 1983) ; 7 items inversés ; score moyen de 1 à 5 |
| **Analyses** | Shapiro-Wilk ; corrélation de Spearman (temps de visionnage non normal, valeurs extrêmes à 5 h et 10 h) ; corrélations exploratoires |

## Résultats

| Association avec le stress perçu | Coefficient | p |
|---|---|---|
| Temps de visionnage (hypothèse principale) | ρ de Spearman = 0,08 | .564 |
| Âge (exploratoire) | r de Pearson = −0,32 | .019 |

Le stress perçu suit une distribution normale (Shapiro-Wilk, p = .95) ; le temps de visionnage non (p < .001).

## Limites

- **Échantillon déséquilibré** : 84,6 % de femmes. Les femmes rapportent en général plus de stress, ce qui peut fausser l'analyse et empêche de généraliser.
- **Mesure du temps de visionnage** : question ouverte, réponses hétérogènes (« 30 min », « 2–3 h ») recodées à la main, donc sources d'erreur.
- **Plan transversal** : impossible de savoir si le visionnage précède le stress ou l'inverse.
- Pas d'ajustement sur l'âge ni le sexe.

## Ce que je ferais autrement

- Ajuster sur l'âge et le sexe avec une régression multiple.
- Mesurer le temps d'écran de façon plus objective (par exemple le relevé de temps d'écran du téléphone) ou avec des tranches horaires fermées.
- Recruter par quotas pour équilibrer les sexes.

## Reproduire l'analyse

1. Ouvrir le dossier du dépôt dans RStudio (R ≥ 4.0).
2. Installer les packages : `install.packages(c("car", "psych"))`.
3. Exécuter `script/Script Projet Stress.R`.

Pour respecter la confidentialité promise aux participants, les données réelles ne sont pas publiées. Le script tourne sur `data/donnees_simulees.csv`, qui a la même structure mais des valeurs aléatoires : les résultats obtenus diffèrent donc de ceux présentés ici. La figure et les tableaux ci-dessus proviennent des données réelles.

## Contenu du dépôt

```
data/      donnees_simulees.csv (données simulées, même structure)
script/    Script Projet Stress.R
figures/   figures du README
doc/       rapport complet (PDF)
```

*LE Ha Tram Anh — Université de Bordeaux, 2025*
