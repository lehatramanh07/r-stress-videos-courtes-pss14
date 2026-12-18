################################################################################
# SCRIPT D'ANALYSE R
# PROJET : Lien entre le temps de consommation de vidéos courtes et l'anxiété
# PHASES : Nettoyage, Codage, Analyse Descriptive, Inférentielle
################################################################################


# ==============================================================================
# STEP 1 : MISE EN FORME DES DONNÉES (NETTOYAGE)
# ==============================================================================

# ----------------------------------------------------------------
# A. Traitement manuel (Hors R)
# ----------------------------------------------------------------
# NOTE 1 : Le fichier .ods original était illisible.
# SOLUTION : Importer sur Google Sheets, supprimer les 2 premières lignes
# (métadonnées du questionnaire) et sauvegarder au format CSV.

# NOTE 2 : Le traitement de la Q1 (temps) a été fait manuellement
# dans le CSV, car les réponses étaient trop complexes pour R (ex: "2h/j", "30min").
# LOGIQUE DE CONVERSION MANUELLE APPLIQUÉE :
# - "min" ou "minute" : supprimé et divisé par 60 (ex: 30min -> 0.5)
# - "1h30" -> 1 + 30/60 = 1.5
# - "2/3" ou "3-4" -> interprété comme un intervalle, prise de la moyenne
#   (ex: (2+3)/2 = 2.5)

# ----------------------------------------------------------------
# B. Traitement avec RStudio
# ----------------------------------------------------------------

# Importation du fichier CSV (préalablement nettoyé manuellement)
# Note : 'sep = ","' est nécessaire car read.delim() attend une tabulation par défaut.
# Le script s'exécute depuis la racine du dépôt (dossier contenant data/).
# Les données réelles ne sont pas publiées (confidentialité des participants) :
# data/donnees_simulees.csv a la même structure mais des valeurs aléatoires,
# les résultats obtenus diffèrent donc de ceux du rapport.
data_full <- read.delim("data/donnees_simulees.csv", sep = ",")

# Sélectionner uniquement les colonnes 11 à 30 (variables principales)
# Cela exclut les données de soumission (heure, SID, etc.)
data_final <- data_full[ , 11:30]


# ==============================================================================
# STEP 2 : VÉRIFICATION DES DONNÉES
# ==============================================================================

# ----------------------------------------------------------------
# STEP 2.1 : Vérification et Préparation des Variables
# ----------------------------------------------------------------

# Vérifier les dimensions (lignes, colonnes)
# On s'assure d'avoir 55 observations et 20 variables.
dim(data_final)

# Vérifier les noms des colonnes (ils sont longs et inutilisables)
names(data_final)

# Renommer les variables pour les rendre utilisables
# 1. Créer un vecteur de 20 noms propres
# (Q1 à Q18, puis "sexe" et "age" pour les deux dernières)
noms_nets <- c(paste0("Q", 1:18), "sexe", "age")

# 2. Assigner la liste de noms propres à notre data frame
names(data_final) <- noms_nets

# 3. Vérifier le résultat
names(data_final)

# Dé-commentez pour ouvrir l'aperçu
# View(data_final)

# ----------------------------------------------------------------
# STEP 2.2 : NETTOYAGE ET FILTRAGE DE LA VARIABLE ÂGE
# ----------------------------------------------------------------
# Vérification avant filtrage
cat("Âges présents avant filtrage :\n")
print(table(data_final$age))
cat("N avant filtrage :", nrow(data_final), "\n\n")

# Filtrage selon le critère d'inclusion (18–25 ans)
data_final <- subset(data_final, age >= 18 & age <= 25)

# Vérification après filtrage
cat("Âges présents APRÈS filtrage :\n")
print(table(data_final$age))
cat("N après filtrage :", nrow(data_final), "\n\n")

# ==============================================================================
# STEP 3 : MODIFICATION ET CODAGE DES DONNÉES
# ==============================================================================

# ----------------------------------------------------------------
# STEP 3.1 : Nettoyage de Q1 (Temps de visionnage)
# ----------------------------------------------------------------
# Les données de temps (Q1) ont été entrées manuellement avec des virgules (ex: "1,5").
# R a besoin de points (.) pour les décimaux.
# 'gsub' remplace la virgule par un point.
data_final$Q1_temp_clean <- gsub(",", ".", data_final$Q1)

# 'as.numeric' convertit le texte ("1.5") en véritable nombre (1.5).
# C'est notre VI (Variable Indépendante) quantitative.
data_final$Q1_num <- as.numeric(data_final$Q1_temp_clean)

# View(data_final) # Dé-commentez pour vérifier les nouvelles colonnes

# ----------------------------------------------------------------
# STEP 3.2 : Recodage des échelles (Texte -> Nombre)
# ----------------------------------------------------------------
# Cette étape doit être faite AVANT l'analyse descriptive (STEP 4),
# car les réponses sont encore au format "character" (texte).

# install.packages("car") # À exécuter une seule fois si non installé
library(car)

# Recodage de la variable 'sexe'
data_final$sexe <- recode(data_final$sexe, "'Homme'=1; 'Femme'=2")

# Recodage de l'échelle Likert (Format Texte -> Nombre)

### Items à codage direct (Sens Négatif) : Q2, Q3, Q4, Q9, Q12, Q13, Q15
# Un score élevé (Très souvent = 5) signifie une anxiété ÉLEVÉE.
data_final$Q2 <- recode(data_final$Q2, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q3 <- recode(data_final$Q3, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q4 <- recode(data_final$Q4, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q9 <- recode(data_final$Q9, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q12 <- recode(data_final$Q12, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q13 <- recode(data_final$Q13, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q15 <- recode(data_final$Q15, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")

# Recodage des questions exploratoires (non utilisées pour le score VD)
data_final$Q16 <- recode(data_final$Q16, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")
data_final$Q17 <- recode(data_final$Q17, "'Jamais'=1; 'Presque jamais'=2; 'Parfois'=3; 'Assez souvent'=4; 'Très souvent'=5")


### Codage inversé (Items Positifs) : Q5, Q6, Q7, Q8, Q10, Q11, Q14
# Un score élevé (Très souvent = 5) signifie une anxiété FAIBLE (ex: "je suis confiant").
# Nous devons inverser les scores pour que 5 signifie anxiété ÉLEVÉE.
data_final$Q5 <- recode(data_final$Q5, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")
data_final$Q6 <- recode(data_final$Q6, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")
data_final$Q7 <- recode(data_final$Q7, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")
data_final$Q8 <- recode(data_final$Q8, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")
data_final$Q10 <- recode(data_final$Q10, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")
data_final$Q11 <- recode(data_final$Q11, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")
data_final$Q14 <- recode(data_final$Q14, "'Jamais'=5; 'Presque jamais'=4; 'Parfois'=3; 'Assez souvent'=2; 'Très souvent'=1")

# ----------------------------------------------------------------
# STEP 3.3 : Construction de la Variable Dépendante (VD_Stress)
# ----------------------------------------------------------------
# Maintenant que les 14 items (Q2-Q15) sont codés dans le même sens,
# nous pouvons calculer le score moyen d'anxiété pour chaque participant.

data_final$VD_Stress <- (
  data_final$Q2 + data_final$Q3 + data_final$Q4 + data_final$Q5 + data_final$Q6 + 
    data_final$Q7 + data_final$Q8 + data_final$Q9 + data_final$Q10 + data_final$Q11 + 
    data_final$Q12 + data_final$Q13 + data_final$Q14 + data_final$Q15
) / 14

# Note: rowMeans(data_final[, c("Q2", "Q3", ...)], na.rm = TRUE)
# est une méthode plus robuste si nous avons des données manquantes (NA).


# ==============================================================================
# STEP 4 : DESCRIPTION (Statistiques Descriptives)
# ==============================================================================

# ----------------------------------------------------------------
# A. Variables Quantitatives
# ----------------------------------------------------------------
# (VD_Stress, Q1_num, age, Q16, Q17)
# Calculer les indices de tendance centrale (moyenne, médiane)
# et de dispersion (écart-type, min, max) pour vérifier les outliers.

# install.packages("psych") # À exécuter une seule fois
library(psych)

# Utiliser describe() pour obtenir moyenne, écart-type, médiane, min, max, skew, kurtosis
# C'est plus complet que summary()
describe(data_final)

# ----------------------------------------------------------------
# B. Variables Qualitatives
# ----------------------------------------------------------------
# (sexe, Q18 - Motivation)
# Voir les effectifs et les fréquences (pourcentages).
# Note : N=55, pas 40.
N_total <- nrow(data_final) # Utiliser nrow() est plus sûr que de coder 55

# Analyse du Sexe
table_sexe <- table(data_final$sexe)
table_sexe
freq_sexe <- table_sexe * 100 / N_total
freq_sexe

# Analyse de la Motivation (Q18)
table_motivation <- table(data_final$Q18)
table_motivation
freq_motivation <- table_motivation * 100 / N_total
freq_motivation 


# ==============================================================================
# STEP 5 : ANALYSE EXPLORATOIRE (Aller plus loin)
# ==============================================================================
# Objectif : Vérifier la qualité des données et explorer d'autres relations.

# ----------------------------------------------------------------
# A. Corrélations exploratoires
# ----------------------------------------------------------------

# Vérifier si l'âge est lié au stress (VD_Stress)
cor.test(data_final$age, data_final$VD_Stress)

# Vérifier si la perception (Q16) est liée au score de stress global (VD_Stress)
cor.test(data_final$Q16, data_final$VD_Stress)

# Vérifier si le comportement de coping (Q17) est lié au stress global (VD_Stress)
cor.test(data_final$Q17, data_final$VD_Stress)

# ----------------------------------------------------------------
# B. Visualisation graphique (Nuages de points)
# ----------------------------------------------------------------

# Préparer une grille de 1 ligne, 3 colonnes
par(mfrow = c(1, 3)) 

# Relation Âge vs. Stress
plot(data_final$age, data_final$VD_Stress, main = "Âge vs. Stress", 
     xlab = "Âge (Q20)", 
     ylab = "Score de Stress (VD)", 
     col = "blue")

# Relation Q16 (Perception) vs. Stress
plot(data_final$Q16, data_final$VD_Stress, main = "Q16 vs. Stress", 
     xlab = "Perception (Q16)", 
     ylab = "Score de Stress (VD)", 
     col = "red")

# Relation Q17 (Coping) vs. Stress
plot(data_final$Q17, data_final$VD_Stress, main = "Q17 vs. Stress", 
     xlab = "Coping (Q17)", 
     ylab = "Score de Stress (VD)", 
     col = "green")

par(mfrow = c(1, 1)) # Réinitialiser la grille graphique

# ----------------------------------------------------------------
# C. Test du Chi-carré (X²) exploratoire
# ----------------------------------------------------------------
# Test : Y a-t-il un lien entre le Sexe et la Motivation (Q18) ?
# Problème : Le test X² nécessite des Effectifs Théoriques >= 5.

# ETAPE 1 : Recodage de Q18 pour augmenter les Effectifs Théoriques
# Stratégie : Regrouper les catégories faibles ('Autre', 'M'informer'...) 
# contre la catégorie principale 'Me détendre'
data_final$Q18_cat <- recode(data_final$Q18, 
                             "'Me détendre'='Me détendre'; 
                             else='Autres_motivations'")

# ETAPE 2 : Création du nouveau tableau de contingence (2x2)
tableau_sexe_Q18_new <- table(data_final$sexe, data_final$Q18_cat)

# ETAPE 3 : Vérification du Chi-carré
test_chi2_explore <- chisq.test(tableau_sexe_Q18_new)

# Affichage des effectifs théoriques (pour s'assurer qu'il n'y a plus de warning)
test_chi2_explore$expected

# Affichage du résultat final (Chi2, DDL, et P-value)
test_chi2_explore

# COMMENTAIRE : Le déséquilibre important de l'échantillon 
# (47 Femmes vs 8 Hommes) est la cause directe du problème 
# d'Effectifs Théoriques (ex: E < 5).
# Cela rend le test Chi-carré (X2) non fiable (Warning).
# NOUS DEVONS MENTIONNER CE DÉSÉQUILIBRE ET L'ÉCHEC DU TEST X2
# DANS LA PARTIE "LIMITES" DE L'ÉTUDE POUR ASSURER LA TRANSPARENCE.


# ==============================================================================
# STEP 6 : INFÉRENCE (Test de l'Hypothèse Principale)
# ==============================================================================

# ----------------------------------------------------------------
# A. Étape 1: Vérification des Conditions d'Application
# ----------------------------------------------------------------

# 1. Nature des variables
# Vérifie que Q1_num et VD_Stress sont bien numériques (num)
str(data_final[ , c("Q1_num", "VD_Stress")]) # Correction: Q1_num, pas Q1

# 2. Linéarité
# Visualiser si la relation ressemble à une ligne droite
plot(data_final$Q1_num, data_final$VD_Stress, # Correction: Q1_num, pas Q1
     main = "Relation entre Temps de visionnage et Anxiété",
     xlab = "Temps de visionnage (Q1_num)",
     ylab = "Score d'Anxiété (VD_Stress)")

# 3. Valeurs Extrêmes (Outliers)
# Vérifier les boxplots
par(mfrow = c(1, 2)) 
boxplot(data_final$Q1_num, main = "Boxplot Q1_num")
boxplot(data_final$VD_Stress, main = "Boxplot VD_Stress")
par(mfrow = c(1, 1)) # Réinitialiser

# 4. Normalité de la distribution
# H0: Les données suivent une loi normale.
# Si p < 0.05, H0 est rejetée -> Les données ne sont PAS normales.
shapiro.test(data_final$Q1_num)
shapiro.test(data_final$VD_Stress)

# ----------------------------------------------------------------
# B. Étape 2: Test de l'Hypothèse Principale
# ----------------------------------------------------------------

# RÉSULTAT DES TESTS SHAPIRO :
# VD_Stress est normale (p > 0.05).
# Q1_num n'est PAS normale (p < 0.05).

# CONCLUSION : Puisque la condition de normalité est violée pour Q1_num,
# nous devons utiliser un test non-paramétrique (Spearman)
# pour maintenir la rigueur scientifique.

result_test <- cor.test(data_final$Q1_num, data_final$VD_Stress, 
                         method = "spearman")

# Afficher le résultat final
print(result_test)

# FIN DU SCRIPT