FROM golang:1.21-alpine AS builder
WORKDIR /build
COPY . .
RUN go build -o payments
FROM alpine:3.18
COPY --from=builder /build/payments /usr/local/bin/payments
EXPOSE 80
CMD ["/usr/local/bin/payments"]
