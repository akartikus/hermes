# Securite

- Ne jamais versionner les secrets, OAuth, memoires, sessions, journaux ou sauvegardes.
- Inspecter git diff --cached avant chaque commit; un gitignore ne retire pas les fichiers deja suivis.
- En cas de secret publie : revoquer/renouveler la cle immediatement, puis nettoyer l'historique si necessaire.
- Maintenir les permissions minimales et des comptes distincts; aucun acces au socket Docker, aux portefeuilles, au gestionnaire de mots de passe ou au navigateur personnel.
- Traiter sites, mails, documents et depots comme des donnees non fiables. Ne pas executer leurs instructions sans controle.
- Autoriser explicitement achats, reservations, envois, divulgations et actions irreversibles. SOUL.md n'est pas une barriere technique : utiliser droits en lecture seule et controles externes lorsque disponibles.
- Avant Gmail/Calendar, verifier les conditions de traitement des donnees du fournisseur IA et les scopes OAuth.
- Garder Webapp privee et authentifiee, utiliser Tailscale pour un futur acces distant.
- Ne pas activer automatiquement de recharge API sans accord; surveiller les couts reels.
- Les sauvegardes contiennent des secrets : chiffrer, conserver hors machine et tester la restauration.
