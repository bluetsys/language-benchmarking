FROM ubuntu:22.04 as base
RUN apt-get update
RUN apt-get install -y openjdk-17-jdk gfortran gnucobol scala lua5.2 sqlite3 yabasic fpc

# ==================================================
FROM base as fortran
WORKDIR /src
COPY fortran/app.f90 .
RUN gfortran -O3 -o ./app app.f90
ENTRYPOINT ["./app"]

# ==================================================
FROM base as lua
WORKDIR /src
RUN apt-get install -y lua-socket
COPY lua/app.lua .
ENTRYPOINT ["lua", "app.lua"]

# ==================================================
FROM base as open-cobol
WORKDIR /src
COPY cobol/app.cbl .
RUN cobc -x -O3 -free -o ./app app.cbl
ENTRYPOINT ["./app"]

# ==================================================
FROM base as scala
WORKDIR /src
COPY scala/app.scala .
RUN scalac -d . app.scala
ENTRYPOINT ["scala", "-nobootcp", "-nc", "-cp", ".", "HelloWorld"]

# ==================================================
FROM base as sqllite
WORKDIR /src
COPY sql-sqlite/app.sql .
ENTRYPOINT ["sh", "-c", "exec sqlite3 -batch -bail < app.sql"]

# ==================================================
FROM base as basic
WORKDIR /src
COPY basic/app.yab .
ENTRYPOINT ["yabasic", "app.yab"]

# ==================================================
FROM base as pascal
WORKDIR /src
COPY pascal/app.pas .
RUN fpc -Si -O3 app.pas
ENTRYPOINT ["./app"]

# ==================================================
FROM gcc as nasm
WORKDIR /src
RUN apt-get update
RUN apt-get install -y nasm
COPY assembly/app.asm .
RUN nasm -f elf64 app.asm -o app.obj
RUN gcc -no-pie -o app app.obj
ENTRYPOINT ["./app"]

# ==================================================
FROM node as node
WORKDIR /src
COPY nodejs/app.js .
ENTRYPOINT ["node", "app.js"]

# ==================================================
FROM gcc as gcc
WORKDIR /src
COPY c/app.c .
RUN gcc -O3 -o app app.c
ENTRYPOINT ["./app"]

# ==================================================
FROM mcr.microsoft.com/dotnet/sdk:11.0 as dotnet-cs
WORKDIR /src
COPY csharp/csharp.csproj .
COPY csharp/Program.cs .
RUN dotnet build -c Release
ENTRYPOINT ["./bin/Release/net11.0/csharp"]

# ==================================================
FROM python as python
WORKDIR /src
COPY python/app.py .
ENTRYPOINT ["python", "app.py"]

# ==================================================
FROM pypy as pypy
WORKDIR /src
COPY python/app.py .
ENTRYPOINT ["pypy", "app.py", "pypy"]

# ==================================================
FROM ruby as ruby
WORKDIR /src
COPY ruby/app.ru .
ENTRYPOINT ["ruby", "--jit", "app.ru"]

# ==================================================
FROM base as openjdk
WORKDIR /src
COPY java/app.java .
RUN javac app.java
ENTRYPOINT ["java", "app", "openjdk"]

# ==================================================
FROM julia as julia
WORKDIR /src
COPY julia/app.jl .
ENTRYPOINT ["julia", "-O3", "app.jl"]

# ==================================================
FROM golang as golang
WORKDIR /src
COPY golang/app.go app.go
RUN go build app.go
ENTRYPOINT ["./app"]

# ==================================================
FROM rust as rust
WORKDIR /src
COPY rust/. .
RUN cargo build --release --locked
ENTRYPOINT ["./target/release/app"]

# ==================================================
FROM r-base as r-base
WORKDIR /src
COPY r-lang/app.r app.r
ENTRYPOINT ["Rscript", "--no-echo", "app.r"]

# ==================================================
FROM zenika/kotlin as kotlin
WORKDIR /src
COPY kotlin/app.kt .
RUN kotlinc -d app.jar app.kt
ENTRYPOINT ["java", "-jar", "./app.jar"]

# ==================================================
FROM dart as dart
WORKDIR /src
COPY dart/app.dart .
RUN dart compile exe -o app app.dart
ENTRYPOINT ["./app"]

# ==================================================
FROM perl as perl
WORKDIR /src
COPY perl/app.pl .
ENTRYPOINT ["perl", "app.pl"]

# ==================================================
FROM swift as swift
WORKDIR /src
COPY swift/app.swift .
RUN swiftc -O -g app.swift
ENTRYPOINT ["./app"]

# ==================================================
FROM intel/oneapi-hpckit:devel-ubuntu22.04 as intelfortran
WORKDIR /src
COPY fortran/app.f90 .
RUN ifort -O3 -o ./app app.f90
ENTRYPOINT ["./app", " - intel"]

# ==================================================
FROM php:8.4-cli as php
WORKDIR /src
COPY php/app.php .
ENTRYPOINT ["php", "-d", "opcache.jit=disable", "app.php"]

# ==================================================
FROM gcc:latest as cpp
WORKDIR /src
COPY cpp/app.cpp .
RUN g++ -std=c++17 -O3 -o app app.cpp
ENTRYPOINT ["./app"]

# ==================================================
FROM gcc:latest as zig
WORKDIR /src
RUN curl -fsSL https://ziglang.org/download/0.15.2/zig-x86_64-linux-0.15.2.tar.xz -o /tmp/zig.tar.xz \
    && echo '02aa270f183da276e5b5920b1dac44a63f1a49e55050ebde3aecc9eb82f93239  /tmp/zig.tar.xz' | sha256sum -c - \
    && mkdir -p /opt/zig \
    && tar -xJf /tmp/zig.tar.xz -C /opt/zig --strip-components=1 \
    && rm /tmp/zig.tar.xz
COPY zig/app.zig .
RUN /opt/zig/zig build-exe -O ReleaseFast -lc -femit-bin=app app.zig
ENTRYPOINT ["./app"]

# ==================================================
FROM base as haskell
WORKDIR /src
RUN apt-get update && apt-get install -y --no-install-recommends ghc
COPY haskell/app.hs .
RUN ghc -O2 -o app app.hs
ENTRYPOINT ["./app"]
