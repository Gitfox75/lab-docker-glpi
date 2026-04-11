# 🐳 Lab Docker GLPI

Stack Docker multi-container GLPI pour le lab AIS.

## 📦 Services

| Service | Image | Rôle |
|---|---|---|
| glpi | Custom (Debian 12) | Application GLPI 10.0.15 |
| mariadb | mariadb:10.11 | Base de données |
| redis | redis:7-alpine | Cache session |

## 📁 Structure

```
lab-docker-glpi/
├── docker-compose.yml       # Orchestration des services
├── .env.example             # Template des variables
├── .gitignore               # Fichiers exclus de Git
└── docker/
    └── glpi/
        ├── Dockerfile       # Construction image GLPI
        ├── entrypoint.sh    # Démarrage du conteneur
        └── glpi-apache.conf # Configuration Apache
```

## 🚀 Déploiement

### 1. Cloner le repo
```bash
git clone git@github.com:saidpro-lab/lab-docker-glpi.git
cd lab-docker-glpi
```

### 2. Configurer les variables
```bash
cp .env.example .env
nano .env
```

### 3. Lancer la stack
```bash
docker compose up -d
```

### 4. Vérifier les conteneurs
```bash
docker compose ps
docker compose logs -f
```

### 5. Accéder à GLPI

http://IP_DE_LA_VM:8080


## ⚠️ Configuration GLPI Setup

Lors du premier lancement, l'assistant GLPI demande les infos de connexion :

| Champ | Valeur |
|---|---|
| Serveur SQL | `db` |
| Utilisateur | valeur de `MYSQL_USER` dans `.env` |
| Mot de passe | valeur de `MYSQL_PASSWORD` dans `.env` |
| Base de données | valeur de `MYSQL_DATABASE` dans `.env` |

> 💡 Le serveur SQL est toujours `db` — c'est le nom du service Docker, pas le nom de la base.

## 🔄 Commandes utiles

```bash
# Arrêter la stack
docker compose down

# Voir les logs
docker compose logs -f glpi

# Redémarrer un service
docker compose restart glpi

# Mettre à jour depuis GitHub
git pull && docker compose up -d --build
```

## ⚠️ Sécurité

- Le fichier `.env` n'est **jamais commité** sur GitHub
- Copier `.env.example` → `.env` et remplir les valeurs
- Ne jamais partager le `.env` réel

## 📝 Contexte

Lab réalisé dans le cadre de la formation **AIS Bac+3**.
