#!/bin/bash

# --- Configurações / Variáveis ---
PASSWORD=$(openssl passwd -6 Senha123)
GROUPS=("GRP_ADM" "GRP_VEN" "GRP_SEC")
DIRS=("/publico" "/adm" "/ven" "/sec")

# Mapeamento de usuários por grupo
ADM_USERS=("carlos" "maria" "joao")
VEN_USERS=("debora" "sebastiana" "roberto")
SEC_USERS=("josefina" "amanda" "rogerio")

echo "[INFO] Iniciando provisionamento da infraestrutura..."

# 1. Criação de Diretórios
echo "[STEP 1] Criando diretórios..."
for dir in "${DIRS[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir "$dir"
        echo "  - Diretório $dir criado."
    fi
done

# 2. Criação de Grupos
echo "[STEP 2] Criando grupos..."
for group in "${GROUPS[@]}"; do
    groupadd -f "$group" # -f garante que não dê erro se o grupo já existir
done

# 3. Criação de Usuários (Loop Modular)
create_users() {
    local group=$1
    shift
    local users=("$@")
    
    echo "  - Provisionando membros do grupo $group..."
    for user in "${users[@]}"; do
        useradd "$user" -m -s /bin/bash -p "$PASSWORD" -G "$group"
    done
}

echo "[STEP 3] Criando usuários e atribuindo grupos..."
create_users "GRP_ADM" "${ADM_USERS[@]}"
create_users "GRP_VEN" "${VEN_USERS[@]}"
create_users "GRP_SEC" "${SEC_USERS[@]}"

# 4. Permissões
echo "[STEP 4] Ajustando permissões e ownership..."
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm /ven /sec
chmod 777 /publico

echo "[SUCCESS] Infraestrutura configurada com sucesso!"