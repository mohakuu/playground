include .env

noop: ;

.PHONY: build run down restart rerun log ps

build:
	@docker-compose build

run:
	@docker compose up -d

down:
	@docker compose down

restart:
	down run
rerun:
	build run
