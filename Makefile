.PHONY: all build clean rebuild help

IMAGE_NAME ?= dexed-builder

all: build

build:
	@chmod +x ./build.sh
	@./build.sh

rebuild:
	@docker build --no-cache -t $(IMAGE_NAME) .
	@./build.sh

clean:
	@echo "Removing Docker image $(IMAGE_NAME) and temporary containers..."
	@docker rm -f $$(docker ps -aq --filter "name=plugin-builder-") 2>/dev/null || true
	@docker rmi -f $(IMAGE_NAME) 2>/dev/null || true

help:
	@echo "Available targets:"
	@echo "  make          - run build.sh (default)"
	@echo "  make build    - run build.sh"
	@echo "  make rebuild  - rebuild Docker image without cache and run build.sh"
	@echo "  make clean    - remove Docker image and leftover temporary containers"
