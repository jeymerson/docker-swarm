# -*- mode: ruby -*-
# vi: set ft=ruby :

NODES = {
  "master" => { ip: "100", mem: 1024, cpu: 1 },
  "node01" => { ip: "101", mem: 1024, cpu: 1 },
  "node02" => { ip: "102", mem: 1024, cpu: 1 },
  "node03" => { ip: "103", mem: 1024, cpu: 1 }
}

Vagrant.configure("2") do |config|
  NODES.each do |name, opts|
    config.vm.define name do |node|
      node.vm.box = "bento/ubuntu-22.04"
      node.vm.hostname = name
      node.vm.network "private_network", ip: "10.10.10.#{opts[:ip]}"

      node.vm.provider "virtualbox" do |vb|
        vb.name = name
        vb.memory = opts[:mem]
        vb.cpus = opts[:cpu]
      end

      node.vm.provision "shell", path: "docker.sh"

      if name == "master"
        node.vm.provision "shell", path: "master.sh"
      else
        node.vm.provision "shell", path: "worker.sh"
      end
    end
  end
end
