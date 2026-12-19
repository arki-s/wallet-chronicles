COMPOSE ?= docker compose

.DEFAULT_GOAL := help

.PHONY: up down ps build logs shell makemigrations migrate-plan migrate help

help:
	@echo "Available commands:"
	@echo " make up             - Docker起動"
	@echo " make down           - Docker停止"
	@echo " make ps             - Dockerコンテナの状態確認"
	@echo " make build          - Dockerイメージのビルド"
	@echo " make logs           - Dockerログの表示"
	@echo " make shell          - Djangoシェルの起動"
	@echo " make makemigrations - マイグレーションファイルの作成"
	@echo " make migrate-plan   - マイグレーションプランの表示"
	@echo " make migrate        - DBへのマイグレーションの適用"

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

ps:
	$(COMPOSE) ps

build:
	$(COMPOSE) build

logs:
	$(COMPOSE) logs -f

shell:
	$(COMPOSE) exec backend python manage.py shell

makemigrations:
	$(COMPOSE) exec backend python manage.py makemigrations

migrate-plan:
	$(COMPOSE) run --rm migrate

migrate:
	$(COMPOSE) run --rm migrate python manage.py migrate
