all:
	go build -o govhdx ./bin

windows:
	GOOS=windows GOARCH=amd64 go build -o govhdx.exe ./bin/*.go

generate:
	cd parser/ && binparsegen conversion.spec.yaml | gofmt > vhdx_gen.go

test: FORCE
	go test -v ./...

FORCE:
