# 📱 Étude Corrélationnelle : Vidéos Courtes & Stress Auto-Perçu

![Analyse](https://img.shields.io/badge/Analyse-Corrélationnelle-blue) ![Stats](https://img.shields.io/badge/Stats-Non--Paramétriques-yellow) ![Outil](https://img.shields.io/badge/Outil-Psychométrie-red) ![Traitement](https://img.shields.io/badge/Traitement-Données_Complexes-green)

## 📌 Présentation du Projet

Cette recherche explore le lien entre la consommation quotidienne de vidéos courtes (TikTok, Reels, Shorts) et le niveau de stress auto-perçu chez les étudiants universitaires. Basée sur les travaux de **Jana et al. (2024)**, l'étude a "dé-médicalisé" les concepts cliniques pour s'adapter à un cadre de recherche académique non médical.

**Résultat majeur :** L'hypothèse d'une corrélation positive n'a pas été validée ($\rho=0,082, p=0,564$), mais une découverte inattendue montre que **l'âge influence significativement le stress** ($r=-0,32, p=0,0195$).

---

## 🚀 Objectifs de la Recherche

* **Analyse de corrélation :** Rechercher un lien dans le même sens entre le temps de visionnage et le stress.
* **Opérationnalisation :** Transformer les concepts théoriques en variables mesurables concrètes via des échelles validées.
* **Rigueur méthodologique :** Appliquer des tests statistiques inférentiels adaptés à la distribution des données (Spearman suite à la violation de normalité).

---

## 🛠️ Stack Technique & Méthodologie

* **Outils :** Langage **R** (Traitement des données, tests d'association).
* **Échelle :** Utilisation de la *Perceived Stress Scale* (**PSS-14**) de Cohen et al. (1983).
* **Échantillon :** $N=52$ étudiants universitaires âgés de 18 à 25 ans.

---

## 📊 Analyses Clés & Insights

### 1. Test de l'Hypothèse Principale ($H_{1}$)
* L'analyse ne montre aucune relation statistiquement significative entre le temps de visionnage et le stress.
* Với giá trị $p=0,564$ (supérieure à $\alpha=0,05$), l'hypothèse nulle ($H_{0}$) ne peut être rejetée.

### 2. Découverte Exploratoire : L'Impact de l'Âge
* Une corrélation négative significative a été détectée entre l'âge et le niveau de stress.
* **Insight :** Plus les étudiants sont âgés au sein de la tranche 18-25 ans, plus leur niveau de stress auto-perçu tend à diminuer.

### 3. Limites Méthodologiques
* **Biais d'échantillonnage :** L'échantillon présente un déséquilibre de genre sévère avec **84,6% de femmes** (44 femmes contre 8 hommes).
* Ce biais limite la validité externe et empêche la généralisation des résultats à l’ensemble des étudiants.

---

## 📂 Structure du Repository

* `data/` : Contient le fichier de données nettoyé au format CSV.
* `Script/` : Code source R pour le traitement et les analyses statistiques.
* `Rapport_de_Recherche.pdf` : Rapport complet détaillant le cadre théorique et l'analyse critique.

---
*Réalisé par **Lê, H. T. A** - Novembre 2025*
