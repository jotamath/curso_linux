#!/bin/bash

# --- Variáveis ---
REPO_URL="https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip"
TEMP_DIR="/tmp/web-project"
WEB_DIR="/var/www/html"

echo "[INFO] Iniciando o provisionamento do servidor Apache..."

# 1. Atualização do Sistema
echo "[STEP 1] Atualizando repositórios e pacotes..."
apt-get update -y && apt-get upgrade -y

# 2. Instalação de Dependências
echo "[STEP 2] Instalando Apache e Unzip..."
apt-get install apache2 unzip -y

# 3. Download e Deploy da Aplicação
echo "[STEP 3] Baixando e extraindo os arquivos da aplicação..."

# Garantindo que a pasta temporária esteja limpa
rm -rf $TEMP_DIR
mkdir $TEMP_DIR
cd $TEMP_DIR

wget $REPO_URL -O application.zip
unzip application.zip

# Entra na pasta extraída (ajustando conforme o nome do repositório no zip)
cd linux-site-dio-main

# Move os arquivos para o diretório do Apache
echo "[STEP 4] Movendo arquivos para o diretório do servidor web..."
cp -R * $WEB_DIR/

# 4. Finalização
echo "[SUCCESS] Servidor configurado com sucesso!"
echo "[INFO] Acesse através do IP do servidor ou localhost."