# Detect available container engine (docker or podman)
CONTAINER_ENGINE := $(shell (command -v docker > /dev/null && echo docker) || (command -v podman > /dev/null && echo podman))
COMPOSE_CMD := $(shell (command -v docker-compose > /dev/null && echo docker-compose) || (command -v podman-compose > /dev/null && echo podman-compose))

# Error if no container engine is available
ifeq ($(CONTAINER_ENGINE),)
$(error No container engine found. Please install Docker or Podman)
endif

.PHONY: build up down restart logs

build:
	$(COMPOSE_CMD) build

watch:
	$(COMPOSE_CMD) up

up:
	$(COMPOSE_CMD) up

upd:
	$(COMPOSE_CMD) up -d

dev-up:
	$(COMPOSE_CMD) -f docker-compose.dev.yml up --build --force-recreate

dev-upd:
	$(COMPOSE_CMD) -f docker-compose.dev.yml up --build --force-recreate -d

down:
	$(COMPOSE_CMD) down

re: build watch

logs:
	$(COMPOSE_CMD) logs -f

logs-playwright:
	$(COMPOSE_CMD) logs -f playwright

logs-backend:
	$(COMPOSE_CMD) logs -f backend

logs-frontend:
	$(COMPOSE_CMD) logs -f frontend