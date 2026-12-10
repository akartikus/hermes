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

## Etat actuel (10/12/2026)

- C-3PO repond aussi par Telegram (polling, aucun port public), restreint a une liste blanche d'utilisateurs et sans terminal, fichiers ni execution de code. Voir la roadmap pour les tests restants.
- Fuseau Europe/Paris (`timezone` dans `config.yaml`), messages statiques en francais (`display.language`).
- Taches planifiees : gestion par la CLI (`docker compose exec c3po hermes cron list|runs|pause|resume|run|remove`), la page Webapp `/cron` ou une demande a C-3PO. La commande de chat `/cron` n'existe que dans la CLI.
- Compose : rotation des logs (10 Mo x 5), healthcheck sur le port 9120, limites 4 Go / 2 CPU. `config.yaml` et `.env` restent locaux et non versionnes.
- Gmail, Calendar, voix et sauvegardes automatiques ne sont pas encore en place.

Git conserve les configurations de reference; les sauvegardes chiffrees conservent les donnees privees. Voir [architecture](docs/ARCHITECTURE.md), [roadmap](docs/ROADMAP.md), [securite](docs/SECURITY.md) et [sauvegardes](docs/BACKUP.md).

Documentation amont : https://hermes-agent.nousresearch.com/docs/ et https://github.com/NousResearch/hermes-agent . L'image latest est conservee pour correspondre a l'installation actuelle; epingler un digest apres validation.
