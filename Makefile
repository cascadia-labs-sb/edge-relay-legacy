GO ?= go
BIN := bin

.PHONY: all build test vet sidecar clean

all: vet test build

build:
	$(GO) build ./...

sidecar:
	CGO_ENABLED=0 $(GO) build -o $(BIN)/retailer-edi ./cmd/retailer-edi

test:
	$(GO) test -race ./...

vet:
	$(GO) vet ./...

clean:
	rm -rf $(BIN)
