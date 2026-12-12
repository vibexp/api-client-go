.PHONY: generate build vet check tidy hooks-install

# Regenerate the client from the backend spec (see scripts/generate.sh).
generate:
	./scripts/generate.sh

build:
	go build ./...

vet:
	go vet ./...

tidy:
	go mod tidy

# The generation gate: regenerate, then make sure it compiles and vets.
check: generate build vet

hooks-install:
	pre-commit install --install-hooks
