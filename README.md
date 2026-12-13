# ssh-log-analyzer (v1.0)

Outil d'analyse rapide des journaux d'authentification Linux (`auth.log`) permettant d'identifier et de classer les adresses IP les plus agressives lors d'attaques par force brute SSH.

## Fonctionnalités (v1.0)
* Recherche récursive des fichiers `auth.log`.
* Filtrage des tentatives d'authentification échouées (`Failed`).
* Extraction des adresses IPv4 via expression régulière (`grep -oE`).
* Comptage des occurrences et export du **Top 3 des attaquants** dans `top_attaquants.txt`.

## Utilisation
```bash
chmod +x ssh_log_analyzer.sh
./ssh_log_analyzer.sh
cat top_attaquants.txt
```
## Roadmap (Évolutions prévues)
* [x] **v1.0** : Pipeline CLI d'extraction et de classement du Top 3.
* [ ] **v2.0** : Script Bash automatisé (cron) avec seuil d'alerte et bannissement automatique via `ufw`.
* [ ] **v3.0** : Enrichissement des IP via API (AbuseIPDB) et alertes Telegram en Python.
