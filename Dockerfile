FROM golang:1.20-alpine AS builder
WORKDIR /app
COPY main.go .
RUN go build -o go-api main.go

FROM alpine:latest
WORKDIR /root/
COPY --from=builder /app/go-api .
EXPOSE 8080
CMD ["./go-api"]
