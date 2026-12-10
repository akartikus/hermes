# Architecture

```mermaid
flowchart TD
  U[Utilisateur] --> W[Webapp locale]
  W --> C[C-3PO / Hermes]
  C --> G[Gemini API]
  C --> D[(data/c3po)]
  C -. futur .-> T[Outils web / services externes]
  U -. futur .-> R[R2-D2 / Hermes]
  R -. futur .-> E[(data/r2d2)]
  R -. futur .-> P[GitHub / CI/CD / SSH]
```

C-3PO est le seul service actif; R2-D2 reste un modele de configuration. Chaque agent aura ses propres secrets, memoires, espaces de travail et identifiants. Aucun montage du socket Docker ou du systeme de fichiers hote hors volume dedie.

Le port 9120 est publie sur 127.0.0.1 uniquement. L'authentification doit rester active. Les integrations et l'isolation des reseaux doivent etre testees avant de donner des droits externes.

Les fichiers SOUL.md et exemples sont versionnes; la configuration active, les sessions, skills generes, memoires, bases et secrets restent locaux. Pour publier un skill, le relire puis autoriser explicitement son chemin.

Migration future : verifier image ARM64, quotas Oracle, stockage et permissions. Restaurer les donnees chiffrees, pas les images AMD64. Utiliser Tailscale/SSH sans ouvrir publiquement la Webapp.
