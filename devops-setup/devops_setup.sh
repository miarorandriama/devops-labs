#!/bin/bash

set -e

echo "🔄 Mise à jour du système..."
sudo apt update && sudo apt upgrade -y

echo "✅ Installation de Git..."
sudo apt install -y git

echo "✅ Installation de VS Code..."
if ! command -v code &> /dev/null; then
    wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
    sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/
    sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] \
        https://packages.microsoft.com/repos/vscode stable main" > /etc/apt/sources.list.d/vscode.list'
    sudo apt update
    sudo apt install -y code
    rm -f packages.microsoft.gpg
else
    echo "🆗 VS Code déjà installé."
fi

echo "✅ Installation de Python 3 et pip..."
sudo apt install -y python3 python3-pip

echo "✅ Installation de Docker..."
if ! command -v docker &> /dev/null; then
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    rm get-docker.sh
else
    echo "🆗 Docker déjà installé."
fi
sudo usermod -aG docker $USER

echo "✅ Installation de Docker Compose (v2)..."
DOCKER_COMPOSE_VERSION=$(docker compose version 2>/dev/null || true)
if [ -z "$DOCKER_COMPOSE_VERSION" ]; then
    sudo apt install -y docker-compose-plugin
else
    echo "🆗 Docker Compose déjà installé."
fi

echo "✅ Installation de Kubernetes (kubectl)..."
if ! command -v kubectl &> /dev/null; then
    curl -LO "https://dl.k8s.io/release/$(curl -sL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
    sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
    rm kubectl
else
    echo "🆗 kubectl déjà installé."
fi

echo "✅ Installation d'Ansible..."
sudo apt install software-properties-common -y
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install ansible -y
ansible --version

echo "✅ Installation de Terraform..."
if ! command -v terraform &> /dev/null; then
    sudo apt install -y gnupg software-properties-common curl
    curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
        https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
        sudo tee /etc/apt/sources.list.d/hashicorp.list
    sudo apt update
    sudo apt install -y terraform
else
    echo "🆗 Terraform déjà installé."
fi

echo "✅ Installation de l’AWS CLI v2..."
if ! command -v aws &> /dev/null; then
    curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
    unzip awscliv2.zip
    sudo ./aws/install
    rm -rf aws awscliv2.zip
else
    echo "🆗 AWS CLI déjà installé."
fi

echo "🎉 Tous les outils DevOps de base sont installés ou mis à jour !"
echo "🔁 Tu devras peut-être redémarrer ta session pour que les groupes (ex: Docker) soient appliqués."

