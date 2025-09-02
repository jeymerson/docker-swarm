#!/bin/bash
# Este arquivo é sobrescrito pelo master.sh com o comando de join
if [ -f /vagrant/worker.sh ]; then
  bash /vagrant/worker.sh
fi
