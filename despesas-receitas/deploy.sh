#!/bin/bash
# ============================================================
# Script de deploy - Despesas & Receitas na VM Univates
# IP: 177.44.248.66
# ============================================================

set -e

echo "=== DEPLOY: Despesas & Receitas ==="
echo ""

# ── 1. Atualizar pacotes ────────────────────────────────────
echo "[1/7] Atualizando sistema..."
sudo apt update -y && sudo apt upgrade -y

# ── 2. Instalar Java 17 ─────────────────────────────────────
echo "[2/7] Instalando Java 17..."
sudo apt install -y openjdk-17-jdk
java -version

# ── 3. Instalar Maven ───────────────────────────────────────
echo "[3/7] Instalando Maven..."
sudo apt install -y maven
mvn -version

# ── 4. Instalar PostgreSQL ──────────────────────────────────
echo "[4/7] Instalando PostgreSQL..."
sudo apt install -y postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Criar banco e usuário
echo "[4b] Configurando banco de dados..."
sudo -u postgres psql -c "CREATE DATABASE despesas_receitas;" 2>/dev/null || echo "Banco já existe."
sudo -u postgres psql -c "ALTER USER postgres WITH PASSWORD 'postgres';"
sudo -u postgres psql -d despesas_receitas -f /home/ubuntu/despesas-receitas/src/main/resources/db/dados.sql

# ── 5. Fazer build da aplicação ─────────────────────────────
echo "[5/7] Compilando aplicação..."
cd /home/ubuntu/despesas-receitas
mvn clean package -DskipTests

# ── 6. Liberar porta 8080 no firewall ───────────────────────
echo "[6/7] Configurando firewall..."
sudo ufw allow 8080/tcp 2>/dev/null || true

# ── 7. Criar serviço systemd ────────────────────────────────
echo "[7/7] Criando serviço systemd..."
sudo bash -c 'cat > /etc/systemd/system/despesas-receitas.service << EOF
[Unit]
Description=Despesas e Receitas Spring Boot App
After=network.target postgresql.service

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/despesas-receitas
ExecStart=/usr/bin/java -jar /home/ubuntu/despesas-receitas/target/despesas-receitas-1.0.0.jar
SuccessExitStatus=143
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF'

sudo systemctl daemon-reload
sudo systemctl enable despesas-receitas
sudo systemctl start despesas-receitas

echo ""
echo "✅ Deploy concluído!"
echo "🌐 Acesse: http://177.44.248.66:8080"
echo ""
sudo systemctl status despesas-receitas
