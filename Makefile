export GOFLAGS=-mod=vendor
export GOPROXY=off

build:
	CGO_ENABLED=0 go build
	CGO_ENABLED=0 go vet

test:
	CGO_ENABLED=0 go test -coverprofile=cover.out
	CGO_ENABLED=0 go tool cover -html=cover.out -o cover.html

test-race:
	go test -race -coverprofile=cover.out
	CGO_ENABLED=0 go tool cover -html=cover.out -o cover.html

check:
	CGO_ENABLED=0 staticcheck
	CGO_ENABLED=0 golint

# for sftp, you'll need a file local/bolong-sftp.conf with credentials
tests-sftp:
	CGO_ENABLED=0 go test -coverprofile=cover.out -tags=sftp
	CGO_ENABLED=0 go tool cover -html=cover.out -o cover.html
	CGO_ENABLED=0 golint

release:
	env GOOS=linux GOARCH=amd64 ./release.sh
	env GOOS=linux GOARCH=386 ./release.sh
	env GOOS=linux GOARCH=arm ./release.sh
	env GOOS=darwin GOARCH=amd64 ./release.sh
	env GOOS=windows GOARCH=amd64 ./release.sh

fmt:
	CGO_ENABLED=0 go fmt

clean:
	CGO_ENABLED=0 go clean
