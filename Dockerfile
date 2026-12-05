FROM rust:1.100.1-trixie AS builder

WORKDIR /usr/src
RUN cargo new --bin changestream-to-redis
COPY Cargo.toml Cargo.lock /usr/src/changestream-to-redis/

WORKDIR /usr/src/changestream-to-redis
RUN cargo build --locked --release
COPY src /usr/src/changestream-to-redis/src
RUN touch /usr/src/changestream-to-redis/src/main.rs
RUN cargo build --locked --release

FROM debian:trixie-slim
COPY --from=builder /usr/src/changestream-to-redis/target/release/changestream-to-redis /
CMD ["/changestream-to-redis"]
