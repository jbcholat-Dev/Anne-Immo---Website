-- Migration 0030 (story 20.9, ticket n° 288 d'Anne du 2026-12-03) : distinguer les R1 et les R2 sur la page « Ma semaine ».
-- R1 : le premier rendez-vous (découverte du projet) ; R2 : le second (présentation de l'avis de valeur, signature du mandat).
-- Une colonne ajoutée, rien de reconstruit : `resultat.etape`, « r1 » ou « r2 » pour une ligne de type « rdv », vide sinon.
-- Les valeurs sont vérifiées par le code (AD-35), pas par la base. Un rendez-vous noté avant cette migration (etape vide)
-- compte comme un R1 : c'était le sens de l'objectif « Rendez-vous ».
-- Une erreur se corrige par une migration suivante, jamais en modifiant celle-ci une fois poussée.

ALTER TABLE resultat ADD COLUMN etape TEXT;
