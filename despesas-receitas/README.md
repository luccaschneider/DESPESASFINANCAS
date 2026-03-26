# Despesas & Receitas — Guia Completo
> Univates · Gerência de Configuração de Software · 2026/A

---

## Estrutura do Projeto

```
despesas-receitas/
├── pom.xml
├── deploy.sh
└── src/main/
    ├── java/com/univates/despesasreceitas/
    │   ├── DespesasReceitasApplication.java   ← Main
    │   ├── entity/
    │   │   ├── Lancamento.java
    │   │   └── Usuario.java
    │   ├── repository/
    │   │   ├── LancamentoRepository.java
    │   │   └── UsuarioRepository.java
    │   ├── service/
    │   │   ├── LancamentoService.java
    │   │   └── UsuarioService.java
    │   └── controller/
    │       └── LancamentoController.java      ← 7 classes total
    └── resources/
        ├── application.properties
        ├── templates/lancamentos.html
        ├── static/css/style.css
        └── db/dados.sql
```

---

## 1 · Rodar localmente (desenvolvimento)

```bash
# Clone / copie o projeto, então:
cd despesas-receitas

# Criar banco local
psql -U postgres -c "CREATE DATABASE despesas_receitas;"
psql -U postgres -d despesas_receitas -f src/main/resources/db/dados.sql

# Rodar
mvn spring-boot:run
# Acesse http://localhost:8080
```

---

## 2 · Deploy na VM (177.44.248.66)

### 2.1 · Conectar via SSH

```bash
ssh usuario@177.44.248.66
# ou com chave:
ssh -i chave.pem ubuntu@177.44.248.66
```

### 2.2 · Enviar o projeto para a VM

```bash
# No seu computador local:
scp -r despesas-receitas/ ubuntu@177.44.248.66:/home/ubuntu/
```

### 2.3 · Instalar dependências na VM

```bash
# Atualizar sistema
sudo apt update && sudo apt upgrade -y

# Java 17
sudo apt install -y openjdk-17-jdk
java -version   # deve mostrar openjdk 17

# Maven
sudo apt install -y maven
mvn -version

# PostgreSQL
sudo apt install -y postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql
```

### 2.4 · Configurar banco de dados

```bash
# Definir senha do postgres
sudo -u postgres psql -c "ALTER USER postgres WITH PASSWORD 'postgres';"

# Criar banco
sudo -u postgres psql -c "CREATE DATABASE despesas_receitas;"

# Popular tabelas (cria estrutura + 10 lançamentos + 1 usuário)
sudo -u postgres psql -d despesas_receitas \
  -f /home/ubuntu/despesas-receitas/src/main/resources/db/dados.sql
```

### 2.5 · Build e execução

```bash
cd /home/ubuntu/despesas-receitas

# Build
mvn clean package -DskipTests

# Rodar em background
java -jar target/despesas-receitas-1.0.0.jar &

# Ou usar o script automatizado:
chmod +x deploy.sh && ./deploy.sh
```

### 2.6 · Liberar porta no firewall

```bash
sudo ufw allow 8080/tcp
sudo ufw status
```

### 2.7 · Configurar como serviço (opcional — mantém rodando após reboot)

```bash
sudo nano /etc/systemd/system/despesas-receitas.service
```

Cole o conteúdo abaixo:

```ini
[Unit]
Description=Despesas e Receitas
After=network.target postgresql.service

[Service]
User=ubuntu
ExecStart=/usr/bin/java -jar /home/ubuntu/despesas-receitas/target/despesas-receitas-1.0.0.jar
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable despesas-receitas
sudo systemctl start despesas-receitas
sudo systemctl status despesas-receitas
```

---

## 3 · Acesso

| Item       | Valor                         |
|------------|-------------------------------|
| URL        | http://177.44.248.66:8080     |
| Login      | admin                         |
| Senha      | admin123                      |

---

## 4 · Comandos úteis

```bash
# Ver logs em tempo real
sudo journalctl -u despesas-receitas -f

# Reiniciar serviço
sudo systemctl restart despesas-receitas

# Verificar se a porta está aberta
ss -tlnp | grep 8080

# Conectar no PostgreSQL
sudo -u postgres psql -d despesas_receitas
```
