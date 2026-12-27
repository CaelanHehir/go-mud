all: build

install:
	@go mod download

lint:
# applique les conventions de Go à tous les fichiers
	@gofmt -w .
# analyseur statique des bugs cachés sur tous les paquets
	@go vet ./...

build-server: lint
	@go build -o go-mud-server ./server

build-cli: lint
	@go build -o go-mud-cli ./cli

build-gui: lint
	@go build -o go-mud-gui ./gui

build: build-server build-cli build-gui

run-server:
	@go run -race ./server

run-client:
	@go run -race ./cli

run-client-gui:
	@go run -race ./gui

test: # pour lancer les fichiers "_test" si y'en a
	go test -v -race ./...

clean:
	@rm -f go-mud-server go-mud-cli go-mud-gui

.PHONY: all lint build-server build-cli build-gui build run-server run-client run-client-gui test clean