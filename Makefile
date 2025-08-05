include .env
export $(shell sed 's/=.*//' .env)

# Geração de código com sqlc
sqlc:
	sqlc generate

# Criar nova migration
migrate-create:
	@if [ -z "$(name)" ]; then \
		echo "Uso: make migrate-create name=nome_da_migration"; \
		exit 1; \
	fi
	migrate create -ext sql -dir internal/db/migrations -seq $(name)

# Rodar migrations up
migrate-up:
	migrate -path internal/db/migrations -database "$(DB_URL)" up

# Rodar migrations down
migrate-down:
	migrate -path internal/db/migrations -database "$(DB_URL)" down

# Build do projeto
build:
	go build -o bin/app main.go

# Testes
test:
	go test ./...

# Limpeza
clean:
	rm -rf bin
