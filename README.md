# 📱 Étude Corrélationnelle : Vidéos Courtes & Stress Auto-Perçu

![R](https://img.shields.io/badge/Analyse-R-blue) ![Statistiques](https://img.shields.io/badge/Stats-Spearman-yellow) ![Psychologie](https://img.shields.io/badge/Discipline-Psychologie-red) ![Données](https://img.shields.io/badge/Donn%C3%A9es-Nettoy%C3%A9es-green)

## 📌 Présentation du Projet

[cite_start]Cette recherche s'inscrit dans une méthode corrélationnelle visant à explorer le lien entre la consommation quotidienne de vidéos courtes (TikTok, Reels, Shorts) et le niveau de stress auto-perçu chez les étudiants universitaires[cite: 15, 38]. Basée sur les travaux de **Jana et al. (2024)[cite_start]**, l'étude a "dé-médicalisé" les concepts cliniques pour s'adapter à un cadre de recherche académique non médical[cite: 19, 26].

[cite_start]**Résultat majeur :** L'hypothèse d'une corrélation positive n'a pas été validée ($\rho=0,082, p=0,564$) [cite: 192, 196][cite_start], mais une découverte inattendue montre que **l'âge influence significativement le stress** ($r=-0,32, p=0,0195$)[cite: 171].

---

## 🚀 Objectifs de la Recherche

* **Analyse de corrélation :** Rechercher un lien dans le même sens entre le temps de visionnage et le stress[cite: 15, 41].
* [cite_start]**Opérationnalisation :** Transformer les concepts théoriques en variables mesurables concrètes via des échelles validées[cite: 16, 71].
* [cite_start]**Rigueur méthodologique :** Appliquer des tests statistiques inférentiels adaptés à la distribution des données (Spearman suite à la violation de normalité)[cite: 189, 190].

---

## 🛠️ Stack Technique & Méthodologie

* **Outils :** Langage **R** (Traitement des données, tests d'association)[cite: 108, 109].
* **Échelle :** Utilisation de la *Perceived Stress Scale* (**PSS-14**) de Cohen et al. (1983) [cite_start][cite: 72].
* **Échantillon :** $N=52$ étudiants universitaires âgés de 18 à 25 ans[cite: 46, 48].

---

## 📊 Analyses Clés & Insights

### 1. Test de l'Hypothèse Principale ($H_{1}$)
* [cite_start]L'analyse ne montre aucune relation statistiquement significative entre le temps de visionnage et le stress[cite: 196].
* [cite_start]Avec une valeur $p=0,564$ (supérieure à $\alpha=0,05$), l'hypothèse nulle ($H_{0}$) ne peut être rejetée[cite: 194].

### 2. Découverte Exploratoire : L'Impact de l'Âge
* [cite_start]Une corrélation négative significative a été détectée entre l'âge et le niveau de stress[cite: 171].
* **Insight :** Plus les étudiants sont âgés au sein de la tranche 18-25 ans, plus leur niveau de stress auto-perçu tend à diminuer[cite: 172].

### 3. Limites Méthodologiques
* [cite_start]**Biais d'échantillonnage :** L'échantillon présente un déséquilibre de genre sévère avec **84,6% de femmes** (44 femmes contre 8 hommes)[cite: 134, 139].
* [cite_start]Ce biais limite la validité externe et empêche la généralisation des résultats à l'ensemble de la population étudiante[cite: 210, 211].

---

## 📂 Structure du Repository

* `data/` : Contient le fichier de données nettoyé au format CSV[cite: 104, 108].
* [cite_start]`Script/` : Code source R pour le traitement et les analyses statistiques[cite: 109].
* `Rapport_de_Recherche.pdf` : Rapport complet détaillant le cadre théorique et l'analyse critique.

---
[cite_start]*Réalisé par **Lê, H. T. A** - Novembre 2025* [cite: 6, 11]
