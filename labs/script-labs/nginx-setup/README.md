# 🧪 NGINX Setup Lab

Ce lab a pour objectif d’installer et configurer un serveur web **NGINX** sur une instance **EC2 Ubuntu** en utilisant un script Bash automatisé.

---

## 🎯 Objectifs

- Lancer une instance EC2 Ubuntu sur AWS
- Se connecter en SSH à la machine distante
- Transférer et exécuter un script d’installation NGINX
- Vérifier le bon fonctionnement du serveur web

---

## 🧱 Prérequis

- Un compte AWS avec EC2 disponible
- Une **instance EC2 Ubuntu** lancée avec :
  - Un **groupe de sécurité** autorisant :
    - Port **22** (SSH)
    - Port **80** (HTTP)
  - Une **clé SSH (.pem)**
- Avoir cloné ce dépôt localement

---

## 🧾 Contenu

- `install_nginx.sh` : script Bash qui automatise l’installation de NGINX

---

## ⚙️ Étapes

### 1. Connexion SSH à l’instance EC2

```bash
ssh -i /chemin/vers/ma-cle.pem ubuntu@<IP_PUBLIQUE_EC2>
```

---

### 2. Transfert du script sur l’instance

Depuis ta machine locale :

```bash
scp -i /chemin/vers/ma-cle.pem install_nginx.sh ubuntu@<IP_PUBLIQUE_EC2>:/home/ubuntu/
```

---

### 3. Exécution du script sur EC2

Une fois connecté à la machine :

```bash
cd /home/ubuntu
chmod +x install_nginx.sh
sudo ./install_nginx.sh
```

---

### 4. Vérification

- Accède à ton instance via le navigateur :

```
http://<IP_PUBLIQUE_EC2>
```

- Tu devrais voir la **page de bienvenue de NGINX**.

---

## 📂 Fichiers

| Fichier              | Description                           |
|----------------------|----------------------------------------|
| `install_nginx.sh`   | Script Bash d’installation automatique |
| `README.md`          | Instructions de ce lab                |

---

## ✅ Résultat attendu

- NGINX est installé et actif sur l’instance EC2.
- La page par défaut est visible via l’IP publique.

---

## 🔁 Étapes suivantes possibles

- Modifier la page d’accueil NGINX (`/var/www/html/index.html`)
- Automatiser l’installation avec Ansible
- Créer une image EC2 (AMI) préconfigurée
