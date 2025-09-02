#!/bin/bash
# Inicia o Swarm no master
MANAGER_IP="10.10.10.100"
sudo docker swarm init --advertise-addr=${MANAGER_IP}

# Salva o comando de join em /vagrant/worker.sh para os nós usarem
sudo docker swarm join-token worker | awk '/docker swarm join/' > /vagrant/worker.sh
