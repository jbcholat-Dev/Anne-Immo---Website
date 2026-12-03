# Story 20.9 : noter les R1 et les R2 sur « Ma semaine »

- Epic : 20 (canaux de prospection, pilotage de la semaine d'Anne)
- Origine : ticket GitHub n° 288 d'Anne, 2026-12-03 : « Je n'arrive pas à renseigner les R1 et R2 réalisés. »
- Statut : review

## Objectif

Anne compte ses rendez-vous en deux temps : le R1 (premier rendez-vous, découverte du projet) et le R2 (second rendez-vous,
avis de valeur et mandat). La page « Ma semaine » ne proposait qu'un « Rendez-vous », sans dire lequel : elle ne pouvait pas
noter ses R2, et ses R1 se mélangeaient avec eux.

## Cause

Ce n'était pas une panne : la page n'avait jamais eu de choix R1 / R2 (story 20.7). Les R1 et R2 existaient ailleurs
(nombres d'un passage du tableau du boîtage, dates sur la fiche d'un contact), pas sur « Ma semaine ».

## Ce qui est fait

- Migration `site/migrations/0030-resultat-r1-r2.sql` : une colonne ajoutée, `resultat.etape` (« r1 » ou « r2 »), rien de
  reconstruit. Valeurs vérifiées par le code (AD-35).
- `espace/src/server/prospection.ts` : une saisie « r1 » ou « r2 » ; « rdv » seul (ancien formulaire, chief of staff) vaut un R1 ;
  un rendez-vous noté avant la migration (etape vide) compte comme un R1. Comptes R1 et R2 par canal, en bonus et en total ;
  la liste des notes dit R1 ou R2.
- `espace/src/pages/semaine.astro` : dans « + Noter », les choix « R1 » et « R2 » remplacent « Rendez-vous » ; chaque carte de
  canal montre « Leads · R1 · R2 » ; « Hors canaux » a une colonne R2 et deux boutons « + 1 R1 » et « + 1 R2 » ; l'objectif
  s'appelle « Rendez-vous (R1) ».
- Accès de Claude : `/api/claude/prospection` accepte `"quoi": "r1" | "r2"` ; `/api/claude/bilan` donne `r2` et `r2Bonus`.

## Choix par défaut (à confirmer par JB)

L'objectif « Rendez-vous » compte les R1 seulement. Raison : le modèle de JB du 2026-11-08 (105 rendez-vous par an pour
22 mandats, 20 %) part du premier rendez-vous ; compter aussi les R2 doublerait les rendez-vous d'un même vendeur.
Les R2 sont affichés à part, sans objectif.

## Ce qui est vérifié (2026-12-03)

- `npm run build` (site et espace) : OK ; `npm run check` (espace) : 0 erreur ; migration 0030 appliquée à la base locale.
- `E2E_2009_SEUL=1 node scripts/e2e-espace.mjs` : 6 contrôles 20.9 au vert (saisies R1 / R2 et « rdv » seul ; ancien rendez-vous
  compté en R1 ; objectif = R1 seulement ; R2 noté depuis la page ; « + 1 R1 » hors canaux ; notes ; téléphone sans
  débordement ; chief of staff et bilan). La dernière ligne « 1 échec(s) » est l'arrêt voulu du mode seul.
- `E2E_2007_SEUL=1` et `E2E_2008_SEUL=1` : toujours au vert (2007 mis à jour : « R1 1 » au lieu de « Rdv 1 »).
- Captures : `/mnt/project-files/espace/r1-r2-semaine/` (ordinateur et téléphone).

## Ce qui reste

- Revue de code en session neuve (story 9.8).
- Fusion par JB ; la migration 0030 part sur la vraie base à la construction de `main`.
- Hors de cette story, à cadrer avec JB et Anne (deuxième moitié du ticket 288) : objectif annuel moins les semaines de
  congés, plan d'action hebdo qui en découle, curseur de la semaine et du mois, objectifs ajustés les mois de congés.
