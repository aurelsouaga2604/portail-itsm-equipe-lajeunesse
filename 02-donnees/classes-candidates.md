# Classes candidates du portail ITSM SLD

Sources : fiches UC01 et UC02, règles de gestion RG-01 à RG-17, grille de priorités et de délais du DSI, courriel du DSI sur l'audit.

Méthode : on relit les fiches et les règles, on classe chaque nom en classe, attribut ou rejeté, puis on rattache chaque verbe à la classe qui possède les données nécessaires.

## 1. Classes retenues (10)

| Classe | Phrase qui la justifie | Attributs principaux |
|---|---|---|
| Utilisateur | UC01, préconditions : « Le collaborateur possède un compte dans l'annuaire Active Directory ». UC02 : « Le portail connaît le manager du collaborateur » | nom, email, identifiantWindows, rôle |
| Ticket | RG-06 : « Tout ticket reçoit à sa création un numéro unique, une date de création et un statut initial » | numero, description, impact, urgence, priorite, statut, dateCreation, diagnostic |
| Incident | UC01 « Déclarer un incident ». RG-02 : le service fixe le type, « incident ou demande » | hérite de Ticket |
| Demande | UC02 « Demander l'accès à un logiciel ». RG-02 : type « incident ou demande » | nomLogiciel, justification |
| Categorie | UC01, étape 2 : « la catégorie et le service concernés ». Pièce 3 : Poste de travail, Messagerie, Accès, Réseau, Impression | libelle |
| ServiceCatalogue | RG-02 : « Tout ticket est rattaché à un service du catalogue, qui fixe son type (incident ou demande), la validation requise et le niveau qui le traite » | libelle, type, validationRequise, niveauTraitement |
| PieceJointe | RG-05 : « Un ticket n'accepte que des fichiers image ou PDF, de 10 Mo au plus chacun » | nomFichier, typeFichier, tailleMo |
| Validation | UC02, étape 6 : « Le manager valide la demande ». RG-11 : manager puis DSI. RG-12 : refus avec motif | ordre, decision, motif, dateDecision |
| NiveauPriorite | RG-08 : « le délai associé à sa priorité ». Grille du DSI : P1 à P4, chacune avec ses délais | priorite, delaiPriseEnCharge, delaiResolution |
| HistoriqueStatut | Exigence d'audit du DSI : « garder l'historique de chaque changement de statut d'un ticket (qui, quand, de quel statut à quel statut) ». RG-09 | ancienStatut, nouveauStatut, dateHeure, motif |

Incident et Demande sont deux sortes de Ticket : Ticket est leur parent commun (généralisation, à dessiner à l'atelier 6).

## 2. Tous les noms, triés

### Attributs

| Nom | Verdict | Justification |
|---|---|---|
| numéro | attribut de Ticket | Valeur simple et unique (RG-06) |
| description, problème | attribut de Ticket | Texte saisi à l'étape 3 de UC01 |
| impact | attribut de Ticket | Valeur dans une liste fermée (énumération Impact) |
| urgence | attribut de Ticket | Valeur dans une liste fermée (énumération Urgence) |
| priorité | attribut de Ticket | Valeur P1 à P4, calculée par le portail (RG-04) |
| statut | attribut de Ticket | Énumération Statut (RG-06, RG-15) |
| date de création | attribut de Ticket | RG-06 |
| tests déjà effectués | attribut diagnostic de Ticket | RG-14 : le N1 transmet ce qu'il a déjà testé |
| nom, e-mail | attributs d'Utilisateur | Valeurs simples |
| compte Windows | attribut identifiantWindows d'Utilisateur | RG-01 : on ne stocke que l'identifiant, l'annuaire reste dehors |
| logiciel | attribut nomLogiciel de Demande | UC02, étape 3 |
| raison du besoin | attribut justification de Demande | UC02, étape 3 |
| type de service | attribut de ServiceCatalogue | RG-02 : incident ou demande |
| validation requise | attribut de ServiceCatalogue | RG-10, RG-11 : aucune, manager, manager puis DSI |
| niveau (N1, N2...) | attribut niveauTraitement de ServiceCatalogue | RG-02 : énumération NiveauTraitement |
| type de fichier, taille | attributs de PieceJointe | RG-05 |
| décision | attribut de Validation | Validée ou refusée |
| motif | attribut de Validation et d'HistoriqueStatut | RG-12 |
| délais | attributs de NiveauPriorite | Grille du DSI |
| date et heure | attribut d'HistoriqueStatut | RG-09 |

### Associations (pas des attributs : piège n°1)

| Nom | Verdict | Justification |
|---|---|---|
| manager | association Utilisateur vers Utilisateur | UC02 : le portail connaît le manager du collaborateur |
| demandeur | association Ticket vers Utilisateur | Le type serait une autre classe |
| technicien affecté | association Ticket vers Utilisateur | Idem |
| auteur (historique) | association HistoriqueStatut vers Utilisateur | RG-09 : auteur, personne ou système. Vide quand le système agit |

### Rejetés

| Nom | Verdict | Justification |
|---|---|---|
| portail | rejeté | C'est le système lui-même, jamais une classe de son propre diagramme |
| annuaire Active Directory | rejeté | Système externe, c'est un acteur. On ne garde que l'identifiant |
| messagerie d'entreprise | rejeté | Système externe, c'est un acteur |
| horloge | rejeté | Acteur temps, sans donnée |
| collaborateur, manager, technicien N1, technicien N2, responsable du support, DSI | rejetés comme classes | Ce sont des rôles tenus par des Utilisateur. Attribut rôle ou généralisation : à trancher à l'atelier 6 |
| équipe (du niveau concerné) | rejeté | Simple groupe de techniciens, désigné par niveauTraitement |
| notification, accusé de réception | rejetés pour l'instant | Messages envoyés par la messagerie. Une classe Notification n'aurait de sens que pour garder les envois en attente (UC01 A4) : à trancher à l'atelier 6 |
| alerte, relance | rejetées | Événements déclenchés par le temps, portés par des opérations |
| connexion, poste, téléphone | rejetés | Contexte technique, aucune donnée à stocker |
| informations obligatoires | rejeté | C'est une règle (RG-03), pas une donnée |
| escalade, résolution, clôture, réouverture, cycle de vie | rejetés | Ce sont des actions et des valeurs de statut |
| jour ouvré | rejeté | Unité de durée |
| catalogue | rejeté | Ensemble de ServiceCatalogue, sans données propres |

## 3. Énumérations (types d'attributs)

- Statut : NOUVEAU, EN_ATTENTE_VALIDATION, REFUSE, EN_COURS, ESCALADE, RESOLU, CLOTURE (liste à finaliser à l'atelier 6)
- Impact : UNE_PERSONNE, UN_SERVICE, UNE_AGENCE
- Urgence : FAIBLE, MOYENNE, HAUTE
- Priorite : P1, P2, P3, P4
- NiveauTraitement : N1, N2_SYSTEMES_RESEAUX, N2_APPLICATIONS
- ValidationRequise : AUCUNE, MANAGER, MANAGER_PUIS_DSI
- Decision : EN_ATTENTE, VALIDEE, REFUSEE

## 4. Verbes rattachés aux classes (opérations)

| Verbe | Source | Opération | Classe | Pourquoi cette classe |
|---|---|---|---|---|
| s'authentifier | UC01 étape 2, RG-01 | seConnecter() | Utilisateur | Elle possède identifiantWindows |
| vérifier les informations obligatoires | UC01 étape 4, RG-03 | verifierInformations() : Boolean | Ticket | Elle possède description, impact et urgence |
| calculer la priorité | UC01 étape 5, RG-04 | calculerPriorite() : Priorite | Ticket | Elle possède impact et urgence |
| contrôler le fichier | UC01 A1 et A2, RG-05 | estValide() : Boolean | PieceJointe | Elle possède le type et la taille |
| changer de statut | RG-09 | changerStatut(nouveauStatut : Statut, auteur : Utilisateur) | Ticket | Elle possède le statut, et crée une ligne d'HistoriqueStatut |
| notifier | UC01 étape 7, RG-07 | notifierDemandeur() | Ticket | Elle connaît son demandeur |
| surveiller le délai | RG-08 | delaiDepasse() : Boolean | Ticket | Elle possède la priorité et la date de création |
| affecter | diagramme d'activité | affecter(technicien : Utilisateur) | Ticket | Elle possède le technicien affecté |
| prendre en charge | diagramme d'activité | prendreEnCharge() | Ticket | Elle possède le statut |
| escalader | RG-14 | escalader(diagnostic : String) | Ticket | Elle possède le diagnostic |
| résoudre | RG-15 | resoudre() | Ticket | Elle possède le statut |
| clôturer | RG-15, RG-16 | cloturer() | Ticket | Elle possède le statut |
| rouvrir | RG-17 | rouvrir() | Ticket | Elle possède le statut |
| valider | UC02 étape 6 | valider() | Validation | Elle possède la décision |
| refuser | UC02 E1, RG-12 | refuser(motif : String) | Validation | Elle possède la décision et le motif |
| relancer le manager | UC02 A3, RG-13 | relancer() | Validation | Elle possède la date de la demande de décision |

Verbes écartés : « enregistrer le ticket » est le travail de la base de données, pas une opération du modèle. « Choisir », « indiquer », « décrire », « confirmer » sont des actions de l'acteur dans l'échange, pas des opérations du système.

## 5. Classe exigée par l'audit du DSI

HistoriqueStatut garde une ligne par changement de statut d'un ticket : ancienStatut, nouveauStatut, dateHeure, auteur (lien vers Utilisateur, vide quand c'est le système) et motif. Un Ticket possède plusieurs HistoriqueStatut, et un HistoriqueStatut n'existe pas sans son Ticket : ce sera une composition à l'atelier 6.

## 6. Décisions prises à l'atelier 6

Les trois points laissés ouverts à l'atelier 5 sont tranchés dans `diagramme-classes.puml` :

- **Priorité d'une Demande** : `impact`, `urgence` et `priorite` restent sur Ticket, car les délais de RG-08 s'appliquent à tous les tickets. Ils sont facultatifs (`[0..1]`) : UC02 ne demande ni impact ni urgence. La règle RG-03 (champs obligatoires) ne vaut que pour un Incident.
- **Rôles** : un attribut `role : Role` sur Utilisateur, pas de classes filles. Les six rôles ne portent pas de données différentes. Le Manager est un Utilisateur avec un manager lui-même (association réflexive `manager`).
- **Notification** : pas de classe. Les envois en attente de RG-07 (UC01 A4) relèvent de la file d'envoi de la messagerie, à voir en séance 3. Le modèle garde l'opération `notifierDemandeur()`.

Ajustements faits en dessinant :

- `Validation` gagne `dateDemande` (nécessaire à `relancer()`, RG-13). `motif` et `dateDecision` sont facultatifs tant que la décision est `EN_ATTENTE`.
- `HistoriqueStatut.ancienStatut` est facultatif : la création du ticket n'a pas d'ancien statut.
- Nouvelle énumération `TypeTicket` (INCIDENT, DEMANDE) pour `ServiceCatalogue.type` (RG-02), et énumération `Role`.
- Un Demande a de 0 à 2 validateurs : 0 pour un service sans validation (RG-10), 1 ou 2 sinon (RG-11).
- Pièces jointes : 0..* par ticket. Nos règles (RG-05) limitent la taille, pas le nombre de fichiers.
- La catégorie d'un ticket se lit via son service (`ServiceCatalogue` → `Categorie`), ce qui évite un ticket dont la catégorie ne correspond pas au service.
- **Délais de `NiveauPriorite` (atelier 7)** : `delaiPriseEnCharge` et `delaiResolution` passent de String à Integer (minutes ouvrées), pour calculer `delaiDepasse()` et écrire un CHECK. `diagramme-classes.puml` et `diagramme-classes.drawio` sont mis à jour.
