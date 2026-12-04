# UC01 - Déclarer un incident

- Acteur principal : Collaborateur (le Manager est un Collaborateur, il peut aussi déclarer un incident)
- Acteurs secondaires : Annuaire Active Directory (via « S'authentifier »), Messagerie d'entreprise
- Déclencheur : Le collaborateur constate que quelque chose ne fonctionne plus et veut le signaler à la DSI.
- Préconditions :
  - Le collaborateur possède un compte dans l'annuaire Active Directory (RG-01).
  - Le portail est joignable depuis son poste ou son téléphone.

En gras : l'acteur. En normal : le système.

## Scénario nominal

1. **Le collaborateur demande à déclarer un incident.**
2. Le portail l'authentifie auprès de l'annuaire (cas inclus « S'authentifier », RG-01), puis lui demande la catégorie et le service concernés, la description du problème, l'impact et l'urgence.
3. **Le collaborateur choisit la catégorie et le service, décrit le problème, indique l'impact et l'urgence.**
4. Le portail vérifie que toutes les informations obligatoires sont renseignées (RG-03).
5. Le portail calcule la priorité à partir de l'impact et de l'urgence (RG-04) et détermine le niveau qui traite le service choisi (RG-02).
6. Le portail enregistre le ticket avec un numéro unique, au statut « Nouveau » (RG-06), et inscrit cette création dans l'historique (RG-09).
7. Le portail envoie par la messagerie d'entreprise un accusé de réception au collaborateur et une notification à l'équipe du niveau concerné (RG-07).
8. Le portail confirme au collaborateur que son incident est enregistré et lui communique le numéro du ticket.

## Scénarios alternatifs

- A1 (à l'étape 3) : le collaborateur joint une capture d'écran ou un autre fichier. Le portail contrôle le type et la taille du fichier (RG-05) et l'accepte. Retour à l'étape 4.
- A2 (à l'étape 3) : le fichier joint est refusé, car son type n'est pas admis ou sa taille est dépassée (RG-05). Le portail informe le collaborateur, écarte le fichier et conserve le reste de la saisie. Le ticket est créé sans le fichier. Retour à l'étape 4.
- A3 (à l'étape 4) : une information obligatoire manque. Le portail indique laquelle (RG-03) et le collaborateur la complète. Retour à l'étape 3.
- A4 (à l'étape 7) : la messagerie d'entreprise est en panne. Le ticket reste enregistré, les notifications sont mises en attente et partiront dès le rétablissement de la messagerie (RG-07). Reprise à l'étape 8.

## Scénarios d'exception

- E1 (aux étapes 3 à 6) : la connexion est coupée avant l'enregistrement du ticket. Aucun ticket n'est créé. Le collaborateur peut appeler le support : un technicien N1 enregistrera le ticket à sa place (cas « Enregistrer un ticket pour un collaborateur »). Fin du cas.
- E2 (à l'étape 2) : l'annuaire refuse l'authentification (compte inconnu ou identifiants faux). Le portail refuse l'accès et aucun ticket n'est créé. Fin du cas. [HYPOTHÈSE] Un stagiaire ou un prestataire sans compte dans l'annuaire passe par le support, qui enregistre le ticket à sa place.
- E3 (à l'étape 2) : l'annuaire est indisponible. Le portail informe le collaborateur qu'il ne peut pas l'identifier pour le moment. Aucun ticket n'est créé. Fin du cas.

## Postconditions

- Un ticket existe, avec un numéro unique, le statut « Nouveau », une priorité calculée et sa date de création (RG-06).
- La création du ticket est inscrite dans l'historique (RG-09).
- Le collaborateur et l'équipe concernée sont notifiés, tout de suite ou dès le rétablissement de la messagerie (RG-07).
- Tant qu'aucun technicien ne l'a pris en charge, le ticket est surveillé : le responsable du support est alerté si le délai est dépassé (RG-08).
- Le ticket suit ensuite son cycle de vie jusqu'à sa clôture : escalade (RG-14), résolution (RG-15), clôture automatique (RG-16) et réouverture (RG-17), décrits dans le diagramme d'activité.

## Règles de gestion appliquées

- RG-01, RG-02, RG-03, RG-04, RG-05, RG-06, RG-07, RG-08, RG-09, RG-14, RG-15, RG-16, RG-17