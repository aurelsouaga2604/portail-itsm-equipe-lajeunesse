# Portail ITSM SLD - Équipe la jeunesse

## Membres et rôles (séance 1)
- Marc-Aurel : Responsable du dépôt
- Essoubo : Chef de projet
- Minlehgui : Analyste métier
- Henry : Architecte

## Hypothèses
Valeurs choisies par l'équipe quand le dossier ne les donne pas. À remplacer par la réponse du DSI si un jeton est joué.

- [HYPOTHÈSE] Priorité (RG-04) : le demandeur déclare l'impact et l'urgence, le portail calcule la priorité avec la matrice de RG-04, seul le support la modifie.
- [HYPOTHÈSE] Délais de prise en charge avant alerte (RG-08) : Haute 1 heure ouvrée, Normale 4 heures ouvrées, Basse 1 jour ouvré.
- [HYPOTHÈSE] Champs obligatoires d'un incident (RG-03) : catégorie, service, description, impact, urgence.
- [HYPOTHÈSE] Pièces jointes (RG-05) : images et PDF, 10 Mo au plus par fichier.
- [HYPOTHÈSE] Manager sans réponse (RG-13) : relance après 2 jours ouvrés, transmission au DSI après 5 jours ouvrés, jamais de validation automatique.
- [HYPOTHÈSE] Le portail lit le manager du demandeur dans l'annuaire Active Directory (UC02).
- [HYPOTHÈSE] Stagiaires et prestataires sans compte dans l'annuaire : pas de compte spécifique en version 1, le support enregistre leurs demandes à leur place.
- [HYPOTHÈSE] Clôture : le technicien passe le ticket à « Résolu », le demandeur confirme ou rouvre, clôture automatique après 3 jours ouvrés sans réponse, réouverture possible 5 jours ouvrés après la clôture.
