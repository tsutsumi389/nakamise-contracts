BUF := go tool -modfile=tools/buf/go.mod buf
BASE ?= .git\#branch=main

.PHONY: generate lint breaking check

generate:
	$(BUF) format -w
	$(BUF) generate
	go mod tidy

lint:
	$(BUF) format -d --exit-code
	$(BUF) lint

breaking:
	$(BUF) breaking --against '$(BASE)'

check: lint
	go build ./...
	go vet ./...
