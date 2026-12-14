# Modèle logique de données

## Tables

MOTOS(id, immatriculation, marque, modele)

LIVREURS(id, nom, prenom, telephone)

DEPOTS(id, nom, adresse)

ZONES(id, nom)

DISTANCES(id, id_depot, id_zone, distance_km)

TOURNEES(id, id_moto, id_livreur, id_depot, id_zone, date_heure_debut, date_heure_fin, recette, carburant)

PANNES(id, id_moto, date_debut, date_fin, description)

PARAMETRES_SALAIRE(id, id_moto, date_effet, montant_minimum, taux_normal, taux_reduit)

SALAIRES(id, id_livreur, id_moto, date_jour, recette_totale, seuil_applique, taux_applique, montant_salaire)

## Relations

- Une moto peut effectuer plusieurs tournées.
- Un livreur peut effectuer plusieurs tournées.
- Un dépôt peut être associé à plusieurs zones.
- Une zone peut être associée à plusieurs dépôts.
- Une distance relie un dépôt à une zone.
- Une moto peut avoir plusieurs pannes.
- Une moto peut avoir plusieurs paramètres de salaire.
- Un livreur peut recevoir plusieurs salaires.

## Règles de gestion

1. Un livreur peut utiliser différentes motos selon les jours.
2. Un livreur ne change pas de moto pendant une tournée.
3. La date de fin d'une tournée doit être après sa date de début.
4. Une panne possède une date de début et une date de fin.
5. La date de fin d'une panne peut être vide.
6. Les paramètres de salaire sont conservés selon leur date d'effet.
7. Le salaire conserve le taux appliqué lors de son calcul.
8. Le taux normal est de 25 %.
9. Le taux réduit est de 8 %.