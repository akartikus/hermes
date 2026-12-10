# Feuille de route

Objectif : remplacer progressivement Muse dans le quotidien, avec des capacites transversales plutot que des skills specifiques a chaque situation.

## Fondations (validees par les tests utilisateur)
- [x] Docker Compose local, C-3PO
- [x] Gemini 3.8 Flash et credits Google AI Pro
- [x] SOUL.md
- [x] Memoire USER.md et MEMORY.md : ecriture autonome et persistance
- [x] Creation et reutilisation du skill english-practice
- [x] Acces a la Webapp locale (parite toolsets web/browser verifiee avec CLI)

## Capacites generales — prochaine phase
- [x] Recherche web fiable, sources et liens directs (mode keyless actif par defaut : rotation entre les endpoints gratuits Exa, Parallel, Firecrawl et Keenable, sans cle ; le fournisseur affiche par `hermes doctor` varie)
- [x] Navigation autonome, pages dynamiques (Chromium 158 local; formulaires a tester)
- [x] Creation et remise de fichiers PDF, Word, Excel et rapports (reportlab, python-docx, openpyxl testes)
- [x] Mini-applications HTML et interfaces interactives (HTML autonome sans CDN teste; apercu Webapp disponible)
- [x] Taches complexes de bout en bout, controle des resultats (scenario Paris 4 pers. sous contraintes teste)
- [x] Reservations et actions externes avec validation (flux d'approbation explicite teste sans action reelle)

## Integrations
- [ ] Gmail : lecture puis brouillons, envoi sur validation
- [ ] Calendar : lecture puis creation sur validation
- [ ] Telegram : bot prive, liste d'utilisateurs autorises (10/12/2026 : polling connecte, TELEGRAM_ALLOWED_USERS defini, echange avec l'utilisateur autorise valide, refus d'un identifiant non autorise observe dans les logs ; toolset Telegram restreint sans terminal/file/code_execution, a tester ; reste : origine du compte refuse a confirmer, home channel pour les notifications)
- [ ] Voix : transcription, synthese, conversations en anglais
- [ ] Services externes et MCP avec permissions minimales

## Autonomie et proactivite
- [ ] Execution longue et en arriere-plan, reprise et annulation
- [ ] Taches recurrentes et planifiees, fuseau horaire Europe/Paris (10/12/2026 : fuseau Europe/Paris configure ; job ponctuel cree, execute et livre sur Telegram, message recu ; reste a tester : tache recurrente sur plusieurs jours, reprise apres redemarrage; point-matinal cree (8h Europe/Paris, livraison Telegram), execution manuelle livree, premier passage automatique attendu le 11/12/2026 ; gestion possible via CLI et page Webapp /cron (job visible, confirme) ; /cron indisponible dans Telegram (cli_only))
- [ ] Surveillance de changements, notifications et rappels
- [ ] Suggestions personnalisees (type Muse Ideas) (10/12/2026 : /suggestions et /blueprint existent dans Hermes ; catalogue de 4 suggestions en attente, aucune acceptee ; textes de la commande en anglais ; Gmail/Calendar requis pour la plupart ; reste a tester : acceptation d'une suggestion, suggestions issues de l'usage)
- [ ] Tableau de bord personnel dynamique

## Fiabilite (securite a appliquer des la premiere integration)
- [ ] Optimisation tokens et cache (reportee volontairement)
- [ ] Suivi des couts API et limites de depenses
- [ ] Isolation, permissions, protection contre injections externes
- [ ] Validation technique des actions sensibles
- [ ] Sauvegardes chiffrees hors machine et test de restauration
- [ ] Versions epinglees et procedure de mise a jour/rollback

## Extension
- [ ] R2-D2 independant : GitHub, SSH, CI/CD, monitoring
- [ ] Communication inter-agents facultative et controlee
- [ ] Oracle Cloud Always Free : verifier quotas, capacite ARM64, disponibilite
- [ ] Tailscale, SSH prive, migration et validation sur VPS

## Critere de validation

Chaque capacite doit faire l'objet d'un test reel et reproductible; une promesse du modele ne suffit pas. L'exemple d'organisation de sorties illustre le niveau d'autonomie attendu, sans constituer un projet specialise.
