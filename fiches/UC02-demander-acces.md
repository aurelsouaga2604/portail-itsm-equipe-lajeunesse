# UC02 - Demander l'accès à un logiciel
 
- Acteur principal : Collaborateur
- Acteurs secondaires : Manager (valide la demande), DSI (valide les logiciels payants), Annuaire Active Directory (via « S'authentifier »), Messagerie d'entreprise
- Déclencheur : Le collaborateur a besoin d'un logiciel ou de l'accès à une application qu'il n'a pas.
- Préconditions :
  - Le collaborateur possède un compte dans l'annuaire Active Directory (RG-01).
  - Le portail connaît le manager du collaborateur. [HYPOTHÈSE] Il le lit dans l'annuaire.
 
En gras : l'acteur. En normal : le système.
 
## Scénario nominal
 
1. **Le collaborateur demande l'accès à un logiciel.**
2. Le portail l'authentifie auprès de l'annuaire (cas inclus « S'authentifier », RG-01), puis lui demande le service souhaité parmi ceux du catalogue (RG-02), le nom du logiciel et la raison de son besoin.
3. **Le collaborateur indique le service, le logiciel et la raison de son besoin.**
4. Le portail enregistre la demande avec un numéro unique, au statut « En attente de validation » (RG-06), et détermine d'après le catalogue qui doit la valider (RG-10).
5. Le portail demande sa décision au manager du collaborateur et notifie le collaborateur que sa demande est en cours de validation (RG-07).
6. **Le manager valide la demande.**
7. Le portail passe la demande au statut « Nouveau », inscrit la validation dans l'historique (RG-09) et transmet la demande au niveau désigné par le catalogue : N1 pour une installation, N2 applications pour un accès à une application métier (RG-02).
8. Le portail notifie le collaborateur que sa demande est validée et prise en charge par la DSI (RG-07).
 
## Scénarios alternatifs
 
- A1 (à l'étape 6) : le logiciel est payant. Après la validation du manager, le portail demande sa décision au DSI (cas « Valider un logiciel payant », RG-11). **Le DSI valide la demande.** Retour à l'étape 7.
- A2 (à l'étape 4) : le service demandé ne requiert aucune validation, par exemple la réinitialisation d'un mot de passe (RG-10). Le portail enregistre la demande directement au statut « Nouveau » (RG-06) et saute les étapes 5 et 6. Reprise à l'étape 7.
- A3 (à l'étape 5) : le manager ne répond pas. Le portail le relance après 2 jours ouvrés. Sans réponse après 5 jours ouvrés, il transmet la décision au DSI, qui valide ou refuse à la place du manager. La demande n'est jamais validée automatiquement (RG-13). [HYPOTHÈSE] Si le DSI valide, retour à l'étape 7.
 
## Scénarios d'exception
 
- E1 (à l'étape 6) : le manager refuse la demande. Il doit en indiquer le motif (RG-12). Le portail passe la demande au statut « Refusée », l'inscrit dans l'historique (RG-09) et notifie le collaborateur avec le motif (RG-07). Fin du cas.
- E2 (à l'étape A1) : le DSI refuse un logiciel payant. Il doit en indiquer le motif (RG-12). Même traitement que E1. Fin du cas.
- E3 (à l'étape 2) : l'annuaire refuse l'authentification ou est indisponible. Le portail refuse l'accès et aucune demande n'est créée. Fin du cas.
 
## Postconditions
 
- Demande validée : elle est au statut « Nouveau », transmise au niveau voulu. Chaque validation est inscrite dans l'historique avec son auteur et sa date (RG-09). Le collaborateur est notifié (RG-07).
- Demande refusée : elle est au statut « Refusée ». Le motif du refus est conservé dans l'historique (RG-09) et communiqué au collaborateur (RG-12).
 
## Règles de gestion appliquées
 
- RG-01, RG-02, RG-06, RG-07, RG-09, RG-10, RG-11, RG-12, RG-13