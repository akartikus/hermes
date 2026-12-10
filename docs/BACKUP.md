# Sauvegarde

`bash scripts/backup.sh` cree une archive chiffree de data/ dans backups/. Le script exige que les conteneurs du projet soient arretes, y compris les sessions temporaires; quitter les chats et lancer `docker compose stop` avant. Il ne redemarre pas les services. Le mot de passe est saisi dans OpenSSL, jamais dans la ligne de commande. Choisir un mot de passe robuste et le conserver separement.

Copier l'archive chiffree hors machine. Pour tester une restauration dans un dossier vide :

```bash
mkdir -m 700 restore-test
set -o pipefail
openssl enc -d -aes-256-cbc -pbkdf2 -iter 600000 -in backups/NOM.tar.gz.enc | tar -xz -C restore-test
```

Verifier les fichiers et supprimer le dossier de test de facon appropriee. AES-CBC avec PBKDF2 assure le chiffrement mais pas une authentification cryptographique de l'archive; ne restaurer que ses propres sauvegardes de confiance. Pour une restauration reelle, arreter tous les agents, conserver les donnees actuelles a part et verifier les permissions avant redemarrage. Une solution de sauvegarde authentifiee (age/restic) est preferable a terme.
