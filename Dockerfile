FROM golang:1.23.3 AS builder

RUN mkdir /app
WORKDIR /app

COPY ./go.mod /app
COPY ./go.sum /app
RUN go mod download

COPY . /app

RUN go build

FROM debian:12.10-slim

RUN mkdir /app

COPY --from=builder /app/pig /app/pig
COPY --from=builder /app/resources /app/resources

EXPOSE 8000
WORKDIR /app
CMD ["./pig"]
