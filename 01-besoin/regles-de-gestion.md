# Règles de gestion du portail ITSM SLD

Une règle de gestion est une contrainte du métier, vraie quelle que soit l'interface, formulée de façon vérifiable. Chaque règle vient du dossier du client. Quand le dossier ne donne pas la valeur exacte, la valeur choisie par l'équipe est marquée [HYPOTHÈSE] (détail dans le README).

## Les règles

| ID | Règle | Source dans le dossier | Citée dans |
|---|---|---|---|
| RG-01 | Un utilisateur n'accède au portail qu'avec son compte Windows, vérifié par l'annuaire Active Directory. | Note de cadrage, contraintes : « se connecter avec leur compte Windows habituel » | UC01, UC02 |
| RG-02 | Tout ticket est rattaché à un service du catalogue, qui fixe son type (incident ou demande), la validation requise et le niveau qui le traite (N1, N2 systèmes et réseaux, N2 applications). | Pièce 3, catalogue de services | UC01, UC02 |
| RG-03 | Un incident ne peut être enregistré sans catégorie, service, description, impact et urgence. [HYPOTHÈSE sur la liste des champs] | Note de cadrage : « les mêmes pannes sont diagnostiquées plusieurs fois, faute d'historique » | UC01 |
| RG-04 | La priorité d'un ticket est calculée par le portail à partir de l'impact (une personne, un service, toute une agence ou le siège) et de l'urgence (faible, normale, élevée) déclarés par le demandeur. Le demandeur ne choisit pas la priorité. Seul le responsable du support peut la modifier. Matrice : une personne = Basse, Basse, Normale ; un service = Basse, Normale, Haute ; toute une agence ou le siège = Normale, Haute, Haute (pour une urgence faible, normale, élevée). [HYPOTHÈSE sur la matrice] | Adjoua : « la priorité, c'est nous qui la fixons » ; Bamba : les commerciaux disent eux-mêmes si c'est urgent ; Traoré : toute l'agence bloquée passe avant une souris au siège | UC01 |
| RG-05 | Un ticket n'accepte que des fichiers image ou PDF, de 10 Mo au plus chacun. Un fichier refusé n'empêche pas l'enregistrement du ticket. [HYPOTHÈSE sur les types et la taille] | Kouassi : « une capture d'écran, mais pas des vidéos de 200 Mo » | UC01 |
| RG-06 | Tout ticket reçoit à sa création un numéro unique, une date de création et un statut initial : « Nouveau » pour un incident, « En attente de validation » pour une demande qui exige une validation. | Note de cadrage : « tracer chaque demande de sa création à sa clôture » | UC01, UC02 |
| RG-07 | Le demandeur est notifié par la messagerie d'entreprise à la création de son ticket, à chaque décision de validation et à chaque changement de statut. Si la messagerie est en panne, les notifications sont envoyées dès son rétablissement. | Note de cadrage : « informer le demandeur de l'avancement sans qu'il ait à relancer » ; « les notifications passent par la messagerie de l'entreprise » | UC01, UC02 |
| RG-08 | Si un ticket n'est pas pris en charge dans le délai associé à sa priorité, le portail alerte automatiquement le responsable du support. Délais : Haute 1 heure ouvrée, Normale 4 heures ouvrées, Basse 1 jour ouvré. [HYPOTHÈSE sur les délais] | Adjoua : « si un ticket traîne sans que personne ne l'ait pris en charge, je veux être alertée automatiquement » | UC01 |
| RG-09 | Chaque changement de statut d'un ticket est enregistré dans l'historique avec son auteur (personne ou système) et sa date et heure. | Note de cadrage : tracer chaque demande ; les mêmes pannes sont diagnostiquées plusieurs fois, faute d'historique | UC01, UC02 |
| RG-10 | La validation requise dépend du service demandé, selon le catalogue : aucune pour une réinitialisation de mot de passe, le manager du demandeur pour l'installation d'un logiciel gratuit et pour l'accès à une application métier. | Pièce 3, catalogue ; Bamba : « c'est moi qui dois valider » ; Kouassi : pas d'accord du manager pour les mots de passe | UC02 |
| RG-11 | Une demande de logiciel payant doit être validée par le manager du demandeur, puis par le DSI, dans cet ordre. | Yao : « tout logiciel payant doit passer par moi en plus du manager » ; pièce 3 : « Manager puis DSI » | UC02 |
| RG-12 | Un refus de demande par le manager ou par le DSI exige un motif. Le motif est communiqué au demandeur. | Bamba : « si je refuse, je dois pouvoir dire pourquoi » | UC02 |
| RG-13 | Une demande sans réponse du manager est relancée après 2 jours ouvrés. Sans réponse après 5 jours ouvrés, la décision est transmise au DSI. Une demande n'est jamais validée automatiquement. [HYPOTHÈSE sur les délais et sur le DSI comme relais] | Bamba : « il ne faudrait pas que tout soit bloqué si je ne réponds pas » mais « je ne veux pas découvrir qu'un stagiaire a accès à l'ERP » | UC02 |

## Contradictions et lacunes du dossier

| # | Contradiction ou lacune | Qui | Décision de l'équipe | Traitement |
|---|---|---|---|---|
| 1 | Qui fixe la priorité ? Le support seul, ou les utilisateurs eux-mêmes ? | Adjoua, Bamba, Traoré | Le demandeur déclare impact et urgence, le portail calcule la priorité, le support peut la corriger (RG-04). | Jeton 1 à jouer. En attendant : [HYPOTHÈSE] |
| 2 | Qui peut fermer un ticket, et quand ? Le N1 dès la réparation, le demandeur après confirmation, ou automatiquement s'il ne répond jamais ? Traoré veut aussi rouvrir. | Adjoua, Kouassi, Traoré | Le technicien passe le ticket à « Résolu ». Le demandeur confirme ou rouvre. Sans réponse après 3 jours ouvrés, clôture automatique. Réouverture possible 5 jours ouvrés après la clôture. | Jeton 2 à jouer. En attendant : [HYPOTHÈSE]. Devient une règle à l'atelier 4 |
| 3 | Le manager valide-t-il « tout » ce que demande son équipe ? Un mot de passe bloqué n'attend pas son accord. | Bamba, Kouassi | Le catalogue fait foi : la validation dépend du service (RG-10). | Tranché sans jeton, par la pièce 3 |
| 4 | Le manager doit tout valider, mais rien ne doit être bloqué s'il est absent. | Bamba | Relance, puis relais au DSI, jamais de validation automatique (RG-13). | [HYPOTHÈSE] |
| 5 | Les agences sans réseau ne peuvent pas ouvrir un portail web. | Traoré, note de cadrage | Pas de mode hors ligne en version 1. Le collaborateur appelle, le technicien N1 enregistre le ticket (cas « Enregistrer un ticket pour un collaborateur »). | Tranché : Traoré donne lui-même la solution |
| 6 | Connexion par compte Windows obligatoire, mais stagiaires et prestataires n'ont pas toujours de compte. | Note de cadrage, Yao | Pas de compte spécifique en version 1. Le support enregistre leurs demandes à leur place. | [HYPOTHÈSE] |
| 7 | Une capture d'écran oui, une vidéo de 200 Mo non, mais aucune limite chiffrée. | Kouassi | Images et PDF, 10 Mo au plus (RG-05). | [HYPOTHÈSE] |
| 8 | Demandes hors périmètre : congés, chatbot, mode sombre, bouton rouge « Urgent » (qui contredit en plus RG-04). | Yao, Bamba, Kouassi | Hors version 1, voir acteurs.md. | Tranché par la note de cadrage |

## À reprendre à l'atelier 4

Escalade N1 vers N2 (le N2 doit recevoir ce que le N1 a déjà testé), clôture automatique, réouverture : ces règles deviendront RG-14 et suivantes quand une fiche les citera, après les réponses aux jetons.