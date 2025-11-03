# petproject-service-write/Dockerfile
FROM golang:1.23-alpine AS builder
WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go build -o write-service ./cmd/write

FROM alpine:3.19
WORKDIR /app
COPY --from=builder /app/write-service .
EXPOSE 8092
CMD ["./write-service"]
