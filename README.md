# 📱 Étude Corrélationnelle : Vidéos Courtes & Stress Auto-Perçu

![Analyse](https://img.shields.io/badge/Analyse-Corrélationnelle-blue) ![Stats](https://img.shields.io/badge/Stats-Non--Paramétriques-yellow) ![Outil](https://img.shields.io/badge/Outil-Psychométrie-red) ![Traitement](https://img.shields.io/badge/Traitement-Données_Complexes-green)

## 📌 Présentation du Projet

Cette recherche explore le lien entre la consommation quotidienne de vidéos courtes (TikTok, Reels, Shorts) et le niveau de stress auto-perçu chez les étudiants universitaires. Basée sur les travaux de **Jana et al. (2024)**, l'étude a "dé-médicalisé" les concepts cliniques pour s'adapter à un cadre de recherche académique non médical.

**Résultat majeur :** L'hypothèse d'une corrélation positive n'a pas été validée ($\rho=0,082$, $p=0,564$), mais une découverte inattendue montre que **l'âge influence significativement le stress** ($r=-0,32$, $p=0,019$).

---

## 🚀 Objectifs de la Recherche

* **Analyse de corrélation :** Tester l'existence d'une corrélation positive entre le temps de visionnage et le niveau de stress auto-perçu.
* **Opérationnalisation :** Transformer les concepts théoriques en variables mesurables concrètes via des échelles validées.
* **Rigueur méthodologique :** Appliquer des tests statistiques inférentiels adaptés à la distribution des données — le test de Spearman a été retenu en remplacement de Pearson suite à la violation de la condition de normalité de la variable indépendante (Shapiro-Wilk : $p < 0,001$).

---

## 🛠️ Stack Technique & Méthodologie

* **Outils :** Langage **R** (traitement des données, tests d'association).
* **Échelle :** Utilisation de la *Perceived Stress Scale* (**PSS-14**) de Cohen et al. (1983).
* **Échantillon :** $N=52$ étudiants universitaires âgés de 18 à 25 ans.

---

## 📊 Analyses Clés & Insights

### 1. Test de l'Hypothèse Principale ($H_{1}$)

* L'analyse ne montre aucune relation statistiquement significative entre le temps de visionnage et le stress.
* Avec une valeur $p=0,564$ (supérieure à $\alpha=0,05$), l'hypothèse nulle ($H_{0}$) ne peut être rejetée.

### 2. Découverte Exploratoire : L'Impact de l'Âge

* Une corrélation négative significative a été détectée entre l'âge et le niveau de stress ($r=-0,32$, $p=0,019$).
* **Insight :** Plus les étudiants sont âgés au sein de la tranche 18-25 ans, plus leur niveau de stress auto-perçu tend à diminuer — un résultat cohérent avec la littérature sur les stratégies de coping (Matud, 2004).

### 3. Limites Méthodologiques

* **Biais d'échantillonnage :** L'échantillon présente un déséquilibre de genre sévère avec **84,6% de femmes** (44 femmes contre 8 hommes). Ce biais compromet la validité externe de l'étude, rendant impossible la généralisation des résultats à l'ensemble de la population étudiante.
* **Format de la variable indépendante :** Le recours à une question ouverte numérique pour mesurer le temps de visionnage a généré une distribution non normale avec des valeurs extrêmes, nécessitant l'abandon des tests paramétriques classiques.

---

## 📂 Structure du Repository

* `data/` : Réponses au questionnaire (export anonymisé, formats CSV et ODS).
* `script/` : Code source R (`Script Projet Stress.R`) pour le traitement et les analyses statistiques.
* `doc/` : Rapport complet (`project2_analyse_stress_videos.pdf`) détaillant le cadre théorique et l'analyse critique.

---

*Réalisé par **Lê, H. T. A** — Novembre 2025*
