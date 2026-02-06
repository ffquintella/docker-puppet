# Makefile for docker-puppet
# Build and push Docker images with OpenVox

# Variables
IMAGE_NAME ?= docker-puppet
REGISTRY ?=
TAG ?= 9.8.24
PLATFORM = linux/amd64

# Full image name
FULL_IMAGE_NAME = $(if $(REGISTRY),$(REGISTRY)/)$(IMAGE_NAME)

.PHONY: help build build-dev build-prod push push-dev push-prod all clean

help: ## Show this help message
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-15s %s\n", $$1, $$2}'

build: build-prod ## Build production image (default)

build-dev: ## Build development image
	@echo "Building development image for $(PLATFORM)..."
	docker build --platform=$(PLATFORM) \
		--target development \
		-t $(FULL_IMAGE_NAME):$(TAG)-dev \
		-t $(FULL_IMAGE_NAME):dev \
		.
	@echo "Development image built successfully!"

build-prod: ## Build production image
	@echo "Building production image for $(PLATFORM)..."
	docker build --platform=$(PLATFORM) \
		--target production \
		-t $(FULL_IMAGE_NAME):$(TAG) \
		-t $(FULL_IMAGE_NAME):latest \
		.
	@echo "Production image built successfully!"

build-all: build-dev build-prod ## Build both development and production images

push-dev: ## Push development image to registry
	@if [ -z "$(REGISTRY)" ]; then \
		echo "Error: REGISTRY variable is not set. Use: make push-dev REGISTRY=your-registry"; \
		exit 1; \
	fi
	@echo "Pushing development image to $(REGISTRY)..."
	docker push $(FULL_IMAGE_NAME):$(TAG)-dev
	docker push $(FULL_IMAGE_NAME):dev
	@echo "Development image pushed successfully!"

push-prod: ## Push production image to registry
	@if [ -z "$(REGISTRY)" ]; then \
		echo "Error: REGISTRY variable is not set. Use: make push-prod REGISTRY=your-registry"; \
		exit 1; \
	fi
	@echo "Pushing production image to $(REGISTRY)..."
	docker push $(FULL_IMAGE_NAME):$(TAG)
	docker push $(FULL_IMAGE_NAME):latest
	@echo "Production image pushed successfully!"

push: push-prod ## Push production image (default)

push-all: push-dev push-prod ## Push both development and production images

all: build-all ## Build all images

clean: ## Remove local images
	@echo "Removing local images..."
	-docker rmi $(FULL_IMAGE_NAME):$(TAG)-dev
	-docker rmi $(FULL_IMAGE_NAME):dev
	-docker rmi $(FULL_IMAGE_NAME):$(TAG)
	-docker rmi $(FULL_IMAGE_NAME):latest
	@echo "Local images removed!"

test: ## Test the built image
	@echo "Testing production image..."
	docker run --rm --platform=$(PLATFORM) $(FULL_IMAGE_NAME):$(TAG) puppet --version
	@echo "Test completed successfully!"
