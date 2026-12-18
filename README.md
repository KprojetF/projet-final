# projet-final
Projet Final — Déploiement d’un site web avec Docker
1. Présentation du projet
Ce projet consiste à déployer un site web sur un environnement Linux en utilisant Docker.

Il permet d’automatiser le déploiement du site  et de consulter des statistiques à partir des journaux du serveur web.

Le projet utilise :

Linux (Ubuntu)
Git et GitHub
Docker
PHP 8.4 et Apache
Scripts Shell
2. Architecture du projet
projet-final/
├── site/
│   └── Fichiers du site web
├── scripts/
│   ├── deploy.sh
│   └── stats.sh
├── Dockerfile
├── .dockerignore
└── README.md
3. Installation sur un nouveau serveur
Prérequis
Installer et disposer de :

Git
Docker
Un environnement Linux
Étape 1 — Cloner le dépôt
git clone https://github.com/KprojetF/projet-final.git
cd projet-final

Étape 2 — Configurer le domaine local
Modifier le fichier /etc/hosts :

sudo nano /etc/hosts
Ajouter la ligne suivante :

127.0.0.1 projet-final.test
Enregistrer les modifications.

Étape 3 — Vérifier les permissions des scripts
ls -l scripts/
Les scripts deploy.sh et stats.sh doivent disposer du droit d’exécution.

Étape 4 — Effectuer le premier déploiement
Depuis la racine du projet :

./scripts/deploy.sh
Ce script automatise la récupération des dernières modifications, la construction de l’image Docker et le lancement du conteneur.

Étape 5 — Vérifier le fonctionnement du site
curl http://projet-final.test:8081
Cette commande permet de vérifier que le serveur répond correctement.

4. Description des scripts
deploy.sh
Ce script automatise le déploiement du site.

Il réalise les opérations suivantes :

Arrêt du script en cas d’erreur.
Positionnement à la racine du projet.
Récupération des modifications depuis la branche main.
Construction de l’image Docker.
Suppression de l’ancien conteneur.
Lancement du nouveau conteneur sur le port 8081.
stats.sh
Ce script analyse les journaux du conteneur Docker afin d’afficher :

Le nombre total de requêtes.
Le nombre d’erreurs HTTP 404.
L’adresse IP la plus active.
La page la plus demandée.
Exécution :

./scripts/stats.sh
5. Configuration Docker
Le Dockerfile utilise l’image php:8.4-apache.

Il permet :

De définir l’image de base.
De copier les fichiers du site dans /var/www/html/.
D’indiquer le port 80 utilisé par Apache.
Le fichier .dockerignore exclut notamment le dossier .git du contexte de construction.

6. Collaboration et contributions
Le développement est organisé avec Git et GitHub.

Le travail collaboratif repose sur :

Des Issues pour répartir les tâches.
Des branches pour isoler les développements.
Des commits pour enregistrer les modifications.
Des Pull Requests pour proposer les changements.
Des revues de code avant la fusion dans main.
La branche principale est protégée par un ruleset afin de contrôler les intégrations.
## Contributions de l'équipe

| Tâche | Réalisée par |
|---|---|
| Écrire le script de statistiques `scripts/stats.sh` | Tachin SRB |
| Écrire le script de déploiement `scripts/deploy.sh` | Tachin SRB |
| Créer le `Dockerfile` et le fichier `.dockerignore` | Kawther Bouadma |
| Mise en ligne sur un serveur Linux | Kawther Bouadma |
| Générer le site dans le dossier `site/` | Florian Motte |
| Rédiger le `README.md` | Kawther Bouadma | Florian Motte