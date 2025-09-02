#!/bin/bash
# Instala Docker e Docker Compose
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker vagrant

# Instala docker-compose (versão estável mais nova)
sudo curl -L "https://github.com/docker/compose/releases/download/1.29.2/docker-compose-$(uname -s)-$(uname -m)" \
  -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
