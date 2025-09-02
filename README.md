# Cluster Docker Swarm com Vagrant

Este projeto cria um **cluster Docker Swarm** utilizando **Vagrant** e **VirtualBox**.  
São provisionadas 4 máquinas virtuais:  

- `master` → Nó **manager** do cluster  
- `node01`, `node02`, `node03` → Nós **workers** do cluster  

Cada máquina tem um IP fixo na rede privada e já vem com **Docker + Docker Compose** instalados.

---

## 🚀 Pré-requisitos

Antes de começar, instale no host:

- [VirtualBox](https://www.virtualbox.org/)
- [Vagrant](https://developer.hashicorp.com/vagrant/downloads)

Verifique se estão disponíveis:
```bash
vagrant -v
virtualbox --help
```

## 📂 Estrutura de Arquivos
```bash
.
├── Vagrantfile       # Configuração das VMs
├── docker.sh         # Script de instalação do Docker
├── master.sh         # Inicializa o Swarm no master
└── worker.sh         # Adiciona os nodes ao cluster
```

## ▶️ Subindo o ambiente

Clone este repositório ou copie os arquivos para uma pasta.

No terminal, dentro da pasta, execute:
```bash
vagrant up
```
Isso criará as 4 máquinas automaticamente, instalará o Docker em todas e configurará o cluster Swarm.

## 🔍 Testando o cluster

* Acesse o nó master:
```bash

vagrant ssh master
```

* Verifique os nós no cluster:

```bash
docker node ls
```
Você deverá ver o master como Leader e os 3 workers listados.


## 💡 Dicas úteis

* Para destruir o ambiente:
```bash
vagrant destroy -f
```
* Para subir novamente:
```bash
vagrant up
```

* Para entrar em qualquer máquina:
```bash
vagrant ssh node01
```

## 📌 Notas

O arquivo master.sh gera automaticamente o comando de join em /vagrant/worker.sh, que é usado pelos nós workers.

Cada nó tem IP fixo:

* Master → 10.10.10.100

* Node01 → 10.10.10.101

* Node02 → 10.10.10.102

* Node03 → 10.10.10.103

## 🌐 Exemplo de Deploy

* Após o cluster estar pronto, você pode testar subindo um serviço Nginx replicado:
```bash
docker service create --name web --replicas 3 -p 8080:80 nginx
```

* Verifique os serviços:
```bash
docker service ls
```
* Verifique em quais nós os containers estão rodando:
```
docker service ps web
```

Agora acesse em seu navegador:
```bash
http://10.10.10.100:8080
```


Você verá a página padrão do Nginx, balanceada entre os nós do cluster.