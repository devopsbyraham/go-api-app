FROM golang:1.21-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o go-api main.go

FROM alpine:latest
WORKDIR /root/
COPY --from=builder /app/go-api .
EXPOSE 8080
CMD ["./go-api"]
