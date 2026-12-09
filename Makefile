######################################################
#            Docker Container Management             #
######################################################

COMPOSE_FILE ?= docker-compose.yml


## Build all Docker images
## Usage: make build
build:
	docker compose -f ${COMPOSE_FILE} build

## Rebuild and start all containers with forced recreation
## Usage: make rebuild
rebuild:
	docker compose -f ${COMPOSE_FILE} up --build -d --remove-orphans --force-recreate

## Start all containers in detached mode
## Usage: make up
up:
	docker compose -f ${COMPOSE_FILE} up -d

## Stop and remove containers
## Usage: make down
down:
	docker compose -f ${COMPOSE_FILE} down

## Stop and remove containers including volumes
## Usage: make down-v
down-v:
	docker compose -f ${COMPOSE_FILE} down -v

## Display container logs
## Usage: make logs
logs:
	docker compose -f ${COMPOSE_FILE} logs

## Display Docker Compose configuration
## Usage: make configs
configs:
	docker compose -f ${COMPOSE_FILE} config

.PHONY: build rebuild up down down-v logs configs


######################################################
#                 Utility Operations                 #
######################################################

## Display this help message with all available commands
## Usage: make help
help:
	@echo "Available commands:"
	@echo "  build      - Build all Docker images"
	@echo "  rebuild    - Rebuild and start all containers with forced recreation"
	@echo "  up         - Start all containers in detached mode"
	@echo "  down       - Stop and remove containers"
	@echo "  down-v     - Stop and remove containers including volumes"
	@echo "  logs       - Display container logs"
	@echo "  configs    - Display Docker Compose configuration"

.PHONY: help