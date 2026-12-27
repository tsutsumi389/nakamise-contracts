BUF := go tool -modfile=tools/buf/go.mod buf
BASE ?= .git\#branch=main

.PHONY: generate lint breaking check secrets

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

# 秘密情報が混ざっていないかを、履歴を含めて調べる。
secrets:
	go run github.com/zricethezav/gitleaks/v8@v8.30.1 git --redact .
