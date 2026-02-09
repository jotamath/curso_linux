#!/bin/bash

# Configurações
BASE_NAME="guest"
START_ID=10
END_ID=13
DEFAULT_PASS=$(openssl passwd -6 Senha123)

echo "[INFO] Criando usuários convidados ($START_ID a $END_ID)..."

for i in $(seq $START_ID $END_ID); do
    USERNAME="${BASE_NAME}${i}"
    
    # Cria o usuário
    useradd "$USERNAME" -c "Usuário convidado" -s /bin/bash -m -p "$DEFAULT_PASS"
    
    # Força a troca de senha no primeiro login (Segurança!)
    passwd "$USERNAME" -e
    
    echo "  - Usuário $USERNAME criado (Senha expirada para troca obrigatória)."
done

echo "[SUCCESS] Processo finalizado."