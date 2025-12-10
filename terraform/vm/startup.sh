#!/bin/bash

# Actualizar sistema
apt update -y && apt upgrade -y

# Instalar dependencias
apt install -y curl wget git build-essential

# Instalar k3s (server)
curl -sfL https://get.k3s.io | sh -

# Instalar NATS
curl -L https://github.com/nats-io/nats-server/releases/download/v2.10.12/nats-server-v2.10.12-amd64.deb -o nats.deb
dpkg -i nats.deb

# Instalar WasmEdge
curl -sSf https://raw.githubusercontent.com/WasmEdge/WasmEdge/master/utils/install.sh | bash

# Instalar agente Azure DevOps
mkdir /azagent && cd /azagent
wget https://vstsagentpackage.azureedge.net/agent/3.240.1/vsts-agent-linux-x64-3.240.1.tar.gz
tar zxvf vsts-agent-linux-x64-3.240.1.tar.gz

# Configuración automática del agente (se completa en DevOps)
