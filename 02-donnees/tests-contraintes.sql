-- ============================================================================
-- Portail ITSM SLD - Tests des contraintes (atelier 8)
-- À exécuter après schema.sql, sur une base PostgreSQL vide :
--   psql -d itsm -f schema.sql
--   psql -d itsm -f tests-contraintes.sql
-- Chaque test indique la règle testée, le résultat attendu et le message obtenu.
-- Les messages ont été relevés en exécutant ce fichier sur PostgreSQL 16.
-- Un test « refus » affiche une erreur : c'est le résultat voulu, la base a bien protégé la règle.
-- ============================================================================

-- ---------- Préparation : données de référence et utilisateurs ----------

-- Grille de délais du DSI (RG-08), en minutes ouvrées (1 jour ouvré = 8 h)
INSERT INTO niveau_priorite (priorite, delai_prise_en_charge_min, delai_resolution_min) VALUES
  ('P1', 30, 240), ('P2', 60, 480), ('P3', 240, 960), ('P4', 480, 2400);

INSERT INTO categorie (libelle) VALUES
  ('Poste de travail'), ('Messagerie'), ('Accès et comptes'), ('Réseau'), ('Impression');

INSERT INTO service_catalogue (libelle, type, validation_requise, niveau_traitement, categorie_id) VALUES
  ('Le poste ne démarre pas ou est très lent', 'INCIDENT', 'AUCUNE', 'N1', (SELECT id FROM categorie WHERE libelle = 'Poste de travail')),
  ('Installation d''un logiciel gratuit du catalogue', 'DEMANDE', 'MANAGER', 'N1', (SELECT id FROM categorie WHERE libelle = 'Poste de travail')),
  ('Installation d''un logiciel payant', 'DEMANDE', 'MANAGER_PUIS_DSI', 'N1', (SELECT id FROM categorie WHERE libelle = 'Poste de travail')),
  ('Impossible d''envoyer ou de recevoir des e-mails', 'INCIDENT', 'AUCUNE', 'N1', (SELECT id FROM categorie WHERE libelle = 'Messagerie')),
  ('Réinitialisation d''un mot de passe', 'DEMANDE', 'AUCUNE', 'N1', (SELECT id FROM categorie WHERE libelle = 'Accès et comptes')),
  ('Accès à une application métier (ERP, CRM)', 'DEMANDE', 'MANAGER', 'N2_APPLICATIONS', (SELECT id FROM categorie WHERE libelle = 'Accès et comptes')),
  ('Perte de connexion d''un poste ou d''une agence', 'INCIDENT', 'AUCUNE', 'N2_SYSTEMES_RESEAUX', (SELECT id FROM categorie WHERE libelle = 'Réseau')),
  ('Imprimante en panne', 'INCIDENT', 'AUCUNE', 'N1', (SELECT id FROM categorie WHERE libelle = 'Impression'));

INSERT INTO utilisateur (nom, email, identifiant_windows, role, manager_id) VALUES
  ('Yao', 'yao@sld.ci', 'yao', 'DSI', NULL);
INSERT INTO utilisateur (nom, email, identifiant_windows, role, manager_id) VALUES
  ('Bamba', 'bamba@sld.ci', 'bamba', 'MANAGER', (SELECT id FROM utilisateur WHERE identifiant_windows = 'yao'));
INSERT INTO utilisateur (nom, email, identifiant_windows, role, manager_id) VALUES
  ('Koffi', 'koffi@sld.ci', 'koffi', 'COLLABORATEUR', (SELECT id FROM utilisateur WHERE identifiant_windows = 'bamba')),
  ('Kouassi', 'kouassi@sld.ci', 'kouassi', 'TECHNICIEN_N1', NULL);


-- ---------- Tests ----------

-- TEST 01 | Incident valide
-- Règle : RG-01, RG-02, RG-03, RG-04, RG-06 : un incident complet est accepté
-- Résultat attendu : succès
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1001, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'NOUVEAU', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Résultat obtenu : INSERT 0 1

-- TEST 02 | Demande valide (logiciel payant, validation manager puis DSI)
-- Règle : RG-02, RG-10 : une demande avec nom du logiciel et justification est acceptée
-- Résultat attendu : succès
INSERT INTO ticket (numero, type, description, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1002, 'DEMANDE', 'Besoin de retoucher les visuels de campagne', 'EN_ATTENTE_VALIDATION', 'Adobe Photoshop', 'Retouche des visuels de campagne', (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Installation d''un logiciel payant'));
-- Résultat obtenu : INSERT 0 1

-- TEST 03 | Pièce jointe valide (image de 2,5 Mo)
-- Règle : RG-05 : image de 10 Mo au plus
-- Résultat attendu : succès
INSERT INTO piece_jointe (ticket_id, nom_fichier, type_fichier, taille_mo)
VALUES ((SELECT id FROM ticket WHERE numero = 1001), 'capture-erreur.png', 'image/png', 2.50);
-- Résultat obtenu : INSERT 0 1

-- TEST 04 | Historique de création (statut précédent vide, auteur vide : le système agit)
-- Règle : RG-09 : la création est inscrite dans l'historique
-- Résultat attendu : succès
INSERT INTO historique_statut (ticket_id, ancien_statut, nouveau_statut, auteur_id)
VALUES ((SELECT id FROM ticket WHERE numero = 1001), NULL, 'NOUVEAU', NULL);
-- Résultat obtenu : INSERT 0 1

-- TEST 05 | Première validation d'une demande (le manager), décision EN_ATTENTE par défaut
-- Règle : RG-11 : le manager valide en premier
-- Résultat attendu : succès
INSERT INTO validation (demande_id, validateur_id, ordre)
VALUES ((SELECT id FROM ticket WHERE numero = 1002), (SELECT id FROM utilisateur WHERE identifiant_windows = 'bamba'), 1);
-- Résultat obtenu : INSERT 0 1

-- TEST 06 | Ticket sans demandeur
-- Règle : RG-01 : un ticket a toujours un demandeur
-- Résultat attendu : refus (colonne demandeur_id NOT NULL)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1003, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'NOUVEAU', NULL, NULL, NULL, (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: null value in column "demandeur_id" of relation "ticket" violates not-null constraint

-- TEST 07 | Ticket sans service du catalogue
-- Règle : RG-02 : tout ticket est rattaché à un service
-- Résultat attendu : refus (colonne service_id NOT NULL)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1004, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'NOUVEAU', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), NULL);
-- Message obtenu : ERROR: null value in column "service_id" of relation "ticket" violates not-null constraint

-- TEST 08 | Deux utilisateurs avec le même compte Windows
-- Règle : RG-01 : un compte Windows identifie un seul utilisateur
-- Résultat attendu : refus (contrainte uq_utilisateur_identifiant_windows)
INSERT INTO utilisateur (nom, email, identifiant_windows, role)
VALUES ('Autre Koffi', 'autre.koffi@sld.ci', 'koffi', 'COLLABORATEUR');
-- Message obtenu : ERROR: duplicate key value violates unique constraint "uq_utilisateur_identifiant_windows"

-- TEST 09 | Incident sans urgence
-- Règle : RG-03 : un incident exige impact et urgence
-- Résultat attendu : refus (contrainte ck_ticket_incident_obligatoires)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1005, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', NULL, 'P1', 'NOUVEAU', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_incident_obligatoires"

-- TEST 10 | Incident sans priorité calculée
-- Règle : RG-04 : la priorité d'un incident est calculée à la création
-- Résultat attendu : refus (contrainte ck_ticket_incident_priorite)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1009, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', NULL, 'NOUVEAU', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_incident_priorite"

-- TEST 11 | Statut qui n'existe pas dans la liste
-- Règle : RG-06 : statuts de la liste fermée du diagramme
-- Résultat attendu : refus (contrainte ck_ticket_statut)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1006, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'TERMINE', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_statut"

-- TEST 12 | Numéro de ticket déjà utilisé
-- Règle : RG-06 : numéro unique
-- Résultat attendu : refus (contrainte uq_ticket_numero)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1001, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'NOUVEAU', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: duplicate key value violates unique constraint "uq_ticket_numero"

-- TEST 13 | Incident en attente de validation
-- Règle : RG-06 : seule une demande attend une validation
-- Résultat attendu : refus (contrainte ck_ticket_statut_demande)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1007, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'EN_ATTENTE_VALIDATION', NULL, NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_statut_demande"

-- TEST 14 | Incident avec un nom de logiciel (champ réservé aux demandes)
-- Règle : Héritage en table unique : nom_logiciel seulement pour une demande
-- Résultat attendu : refus (contrainte ck_ticket_champs_demande)
INSERT INTO ticket (numero, type, description, impact, urgence, priorite, statut, nom_logiciel, justification, demandeur_id, service_id)
VALUES (1008, 'INCIDENT', 'Le poste ne démarre plus', 'UN_SERVICE', 'HAUTE', 'P1', 'NOUVEAU', 'Photoshop', NULL, (SELECT id FROM utilisateur WHERE identifiant_windows = 'koffi'), (SELECT id FROM service_catalogue WHERE libelle = 'Le poste ne démarre pas ou est très lent'));
-- Message obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_champs_demande"

-- TEST 15 | Pièce jointe de 12 Mo
-- Règle : RG-05 : 10 Mo au plus par fichier
-- Résultat attendu : refus (contrainte ck_piece_jointe_taille)
INSERT INTO piece_jointe (ticket_id, nom_fichier, type_fichier, taille_mo)
VALUES ((SELECT id FROM ticket WHERE numero = 1001), 'gros-scan.pdf', 'application/pdf', 12.00);
-- Message obtenu : ERROR: new row for relation "piece_jointe" violates check constraint "ck_piece_jointe_taille"

-- TEST 16 | Pièce jointe qui n'est ni une image ni un PDF
-- Règle : RG-05 : image ou PDF seulement
-- Résultat attendu : refus (contrainte ck_piece_jointe_type)
INSERT INTO piece_jointe (ticket_id, nom_fichier, type_fichier, taille_mo)
VALUES ((SELECT id FROM ticket WHERE numero = 1001), 'demo.mp4', 'video/mp4', 3.00);
-- Message obtenu : ERROR: new row for relation "piece_jointe" violates check constraint "ck_piece_jointe_type"

-- TEST 17 | Troisième validation sur une même demande
-- Règle : RG-11 : au plus 2 validations (manager puis DSI)
-- Résultat attendu : refus (contrainte ck_validation_ordre)
INSERT INTO validation (demande_id, validateur_id, ordre)
VALUES ((SELECT id FROM ticket WHERE numero = 1002), (SELECT id FROM utilisateur WHERE identifiant_windows = 'yao'), 3);
-- Message obtenu : ERROR: new row for relation "validation" violates check constraint "ck_validation_ordre"

-- TEST 18 | Même validateur deux fois sur la même demande
-- Règle : RG-11 : un validateur ne valide qu'une fois
-- Résultat attendu : refus (contrainte uq_validation_demande_validateur)
INSERT INTO validation (demande_id, validateur_id, ordre)
VALUES ((SELECT id FROM ticket WHERE numero = 1002), (SELECT id FROM utilisateur WHERE identifiant_windows = 'bamba'), 2);
-- Message obtenu : ERROR: duplicate key value violates unique constraint "uq_validation_demande_validateur"

-- TEST 19 | Refus d'une demande sans motif
-- Règle : RG-12 : un refus exige un motif
-- Résultat attendu : refus (contrainte ck_validation_refus_motif)
INSERT INTO validation (demande_id, validateur_id, ordre, decision, motif, date_decision)
VALUES ((SELECT id FROM ticket WHERE numero = 1002), (SELECT id FROM utilisateur WHERE identifiant_windows = 'yao'), 2, 'REFUSEE', NULL, CURRENT_TIMESTAMP);
-- Message obtenu : ERROR: new row for relation "validation" violates check constraint "ck_validation_refus_motif"

-- TEST 20 | Changement de statut qui ne change pas le statut
-- Règle : Audit (RG-09) : l'historique garde de vrais changements
-- Résultat attendu : refus (contrainte ck_historique_statuts_differents)
INSERT INTO historique_statut (ticket_id, ancien_statut, nouveau_statut, auteur_id)
VALUES ((SELECT id FROM ticket WHERE numero = 1001), 'NOUVEAU', 'NOUVEAU', (SELECT id FROM utilisateur WHERE identifiant_windows = 'kouassi'));
-- Message obtenu : ERROR: new row for relation "historique_statut" violates check constraint "ck_historique_statuts_differents"

-- TEST 21 | Suppression d'un utilisateur qui a des tickets
-- Règle : RG-01 : ON DELETE RESTRICT, on ne perd pas le demandeur
-- Résultat attendu : refus (contrainte fk_ticket_demandeur)
DELETE FROM utilisateur WHERE identifiant_windows = 'koffi';
-- Message obtenu : ERROR: update or delete on table "utilisateur" violates foreign key constraint "fk_ticket_demandeur" on table "ticket"

-- TEST 22 | Suppression d'un ticket : ses pièces jointes et son historique disparaissent
-- Règle : composition Ticket - PieceJointe / HistoriqueStatut (ON DELETE CASCADE)
-- Résultat attendu : succès, les compteurs passent à 0
SELECT (SELECT count(*) FROM piece_jointe WHERE ticket_id = (SELECT id FROM ticket WHERE numero = 1001)) AS pieces_jointes,
       (SELECT count(*) FROM historique_statut WHERE ticket_id = (SELECT id FROM ticket WHERE numero = 1001)) AS lignes_historique;
-- Résultat obtenu avant suppression : 1 pièce(s) jointe(s) et 1 ligne(s) d'historique
DELETE FROM ticket WHERE numero = 1001;
SELECT (SELECT count(*) FROM piece_jointe) AS pieces_jointes, (SELECT count(*) FROM historique_statut) AS lignes_historique;
-- Résultat obtenu après suppression : 0 pièce(s) jointe(s) et 0 ligne(s) d'historique (la base a tout supprimé d'elle-même)
