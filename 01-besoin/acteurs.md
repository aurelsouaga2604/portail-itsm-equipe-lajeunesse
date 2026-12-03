# Acteurs du portail ITSM SLD

Un acteur est un **rôle** (jamais une personne), joué par une personne ou par un autre système, qui interagit avec le portail. Quatre sortes d'acteurs :
- **Principal** : il déclenche un cas pour atteindre son objectif (placé à gauche du diagramme).
- **Secondaire** : le portail le sollicite pour l'aider (placé à droite).
- **Système externe** : un autre logiciel.
- **Temps** : rien d'humain ne déclenche l'action, un délai s'est écoulé.

## Tableau des acteurs

| Acteur | Type | Objectif vis-à-vis du portail | Phrase du dossier qui le justifie | Pourquoi ce type |
|---|---|---|---|---|
| Collaborateur | Principal | Déclarer un incident, demander un service, suivre l'avancement, rouvrir un ticket | « informer le demandeur de l'avancement sans qu'il ait à relancer » ; « Je veux pouvoir rouvrir » | Il déclenche lui-même les cas pour atteindre son propre objectif. Le portail existe d'abord pour lui. |
| Manager | Principal | Valider ou refuser (avec motif) les demandes d'accès de son équipe ; peut aussi déclarer un incident comme tout collaborateur | « c'est moi qui dois valider tout ce que demande mon équipe » | Il déclenche lui-même le cas « Valider une demande ». C'est aussi une sorte de Collaborateur, qui est principal. Dans « Demander l'accès à un logiciel », lancé par le collaborateur, il intervient comme acteur secondaire. |
| Technicien N1 | Principal | Prendre en charge et résoudre les tickets, escalader vers le N2, enregistrer un appel reçu par téléphone | « Quand je n'arrive pas à régler un problème, je le passe au N2 » ; « il faudra que le technicien enregistre l'appel » | Traiter les tickets est son propre objectif : il déclenche la prise en charge, la résolution, l'escalade et l'enregistrement des appels. |
| Technicien N2 | Principal | Traiter les tickets escaladés (systèmes et réseaux, applications) | « 2 techniciens de niveau 2 (N2, l'un spécialisé systèmes et réseaux, l'autre applications) » | Il déclenche le traitement des tickets escaladés pour atteindre son propre objectif. |
| Responsable du support | Principal | Voir tous les tickets, affecter, fixer la priorité, être alerté, suivre les délais | « Moi je veux voir tous les tickets, savoir qui fait quoi, et pouvoir affecter un ticket » | Il déclenche lui-même l'affectation, la fixation de la priorité et le suivi des délais. |
| DSI | Principal | Valider les logiciels payants, suivre le nombre de tickets et le respect des délais chaque mois | « Tout logiciel payant doit passer par moi en plus du manager » ; « Je veux suivre le nombre de tickets et le respect des délais chaque mois » | Il déclenche lui-même la validation des logiciels payants et la consultation des indicateurs mensuels. Dans une demande de logiciel lancée par un collaborateur, il intervient comme acteur secondaire. |
| Messagerie d'entreprise | Secondaire | Envoyer les notifications aux acteurs | « Les notifications passent par la messagerie de l'entreprise » | Le portail la sollicite pour envoyer chaque notification : elle l'aide, elle ne déclenche rien. |
| Annuaire Active Directory | Système externe | Authentifier les collaborateurs avec leur compte Windows | « se connecter avec leur compte Windows habituel (annuaire Active Directory) » | C'est un autre logiciel de l'entreprise, extérieur au portail, qui vérifie l'identité de l'utilisateur. |
| Horloge | Temps | Déclencher l'alerte quand un ticket n'est pas pris en charge à temps, et la clôture automatique | « je veux être alertée automatiquement » ; « beaucoup ne répondent jamais » | Aucune personne ne déclenche l'alerte ni la clôture : c'est l'écoulement d'un délai. |

## Relations entre acteurs

- Le **Manager** est une sorte de **Collaborateur** (il peut aussi déclarer un incident).
- Le **Technicien N1** et le **Technicien N2** sont des sortes de **Technicien** : les deux traitent des tickets, seul le N1 escalade vers le N2.

## Hors périmètre version 1

Test appliqué : « Si le portail ne le fait pas, quelqu'un s'en plaindra-t-il en version 1 ? »

- **Gestion complète du parc informatique** : exclue explicitement par la note de cadrage du DSI.
- **Gestion des changements** : exclue explicitement par la note de cadrage du DSI.
- **Refacturation aux directions** : exclue explicitement par la note de cadrage du DSI.
- **Demandes de congés (DRH)** : autre domaine métier, ce n'est pas une demande informatique, et le DSI a seulement dit « on verrait ».
- **Chatbot avec intelligence artificielle** : une solution technique, pas un besoin exprimé par le projet.
- **Mode sombre** : un confort d'interface, pas un besoin métier.
- **Gros bouton rouge « Urgent »** : un choix d'interface, qui contredit aussi la priorité fixée par le support.

## Éléments écartés des acteurs

- **Prestataire d'impression** : il reçoit un e-mail du technicien mais ne touche jamais au portail, ce n'est donc pas un acteur.