# Go Scaffold com SQLC e Migrate

## Introdução

Este repositório é um **scaffold** (modelo inicial) para projetos em Go com PostgreSQL, já configurado com:

- **[sqlc](https://docs.sqlc.dev/en/stable/)** para gerar código Go tipado a partir de queries SQL.
- **[golang-migrate](https://github.com/golang-migrate/migrate)** para gerenciamento de migrations.
- **Makefile** para centralizar e simplificar a execução de comandos.

O objetivo é servir como ponto de partida, evitando retrabalho ao configurar um projeto novo.

---

## 📦 O que você precisa instalar

### Go

Baixe e instale a partir de:
https://go.dev/dl/

### SQLC

`go install github.com/sqlc-dev/sqlc/cmd/sqlc@latest`
Certifique-se de que o diretório de binários do Go ($(go env GOPATH)/bin) está no seu PATH.

### Golang Migrate (CLI)

**Linux/macOS**  
`curl -L https://github.com/golang-migrate/migrate/releases/latest/download/migrate.linux-amd64.tar.gz | tar xvz`  
`sudo mv migrate /usr/local/bin`

**Windows (via Chocolatey)**  
`choco install migrate`

**Windows (via Scoop)**  
`scoop install migrate`

### Make

No Windows, instale via:  
`choco install make`  
ou  
`scoop install make`

No Linux/macOS, normalmente já vem instalado.

---

## 📂 Estrutura do Projeto

```
.
├── cmd/
│   └── main.go              # Arquivo de entrada para o projeto
├── internal/
│   └── db/
│       ├── migrations/      # Arquivos .up.sql e .down.sql das migrations
│       ├── query/           # Arquivos .sql com as queries usadas pelo sqlc
│       ├── models.go        # Código gerado pelo sqlc (structs, params, etc.)
│       └── queries.go       # Código gerado pelo sqlc (métodos para queries)
├── Makefile                 # Comandos principais do projeto
├── sqlc.yaml                # Configuração do sqlc
└── main.go                  # Ponto de entrada da aplicação Go
```

---

## 🚀 Comandos disponíveis (Makefile)

- **Gerar código com sqlc**  
  `make sqlc`

- **Criar nova migration**  
  `make migrate-create name=nome_da_migration`

- **Rodar migrations (subir)**  
  `make migrate-up`

- **Rodar migrations (descer)**  
  `make migrate-down`

- **Build do projeto**  
  `make build`

- **Rodar testes**  
  `make test`

---

## 💡 Fluxo de uso

1. Criar uma migration com `make migrate-create`.
2. Escrever o SQL de criação no arquivo `.up.sql` e o de rollback no `.down.sql`.
3. Rodar `make migrate-up` para aplicar as migrations.
4. Rodar `make sqlc` para gerar o código Go com base no novo schema.
5. Usar as funções geradas no seu código Go.

---
