# Hermes — C-3PO & R2-D2

Assistant personnel polyvalent auto-heberge, inspire des capacites de Muse, et futur agent DevOps independant. Hermes Agent + Gemini + Docker Compose.

## Installation existante

Ne pas remplacer les fichiers actifs : comparer le compose et SOUL.md avec les versions locales. Les exemples YAML ne sont pas des configurations completes. Ne jamais copier un .env.example sur un .env existant.

## Nouvelle installation

Prerequis : Docker Compose, compte Gemini API, openssl pour les sauvegardes. Adapter UID/GID dans le .env racine si necessaire. Depuis la racine :

```bash
docker compose pull
docker compose run --rm c3po setup
docker compose run --rm c3po chat
```

Configurer le modele Gemini disponible, puis la Webapp et son authentification dans les fichiers generes, en comparant avec les exemples. Generer des secrets uniques. Demarrer ensuite :

```bash
docker compose up -d
docker compose logs --tail=100 c3po
```

Interface locale : http://localhost:9120. R2-D2 est volontairement absent du Compose actif.

## Administration

```bash
docker compose ps
docker compose restart c3po
docker compose stop c3po
bash scripts/check-git.sh
bash scripts/backup.sh
```

Git conserve les configurations de reference; les sauvegardes chiffrees conservent les donnees privees. Voir [architecture](docs/ARCHITECTURE.md), [roadmap](docs/ROADMAP.md), [securite](docs/SECURITY.md) et [sauvegardes](docs/BACKUP.md).

Documentation amont : https://hermes-agent.nousresearch.com/docs/ et https://github.com/NousResearch/hermes-agent . L'image latest est conservee pour correspondre a l'installation actuelle; epingler un digest apres validation.
