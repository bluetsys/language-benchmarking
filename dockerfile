FROM ubuntu:22.04 as base
RUN apt-get update
RUN apt-get install -y openjdk-17-jdk gfortran gnucobol scala lua5.2 sqlite3 yabasic fpc

# ==================================================
FROM base as fortran
WORKDIR /src
COPY fortran/app.f90 .
RUN gfortran -O3 -o ./app app.f90
RUN ./app >> result.txt

# ==================================================
FROM base as lua
WORKDIR /src
RUN apt-get install -y lua-socket
COPY lua/app.lua .
RUN lua app.lua >> result.txt

# ==================================================
FROM base as open-cobol
WORKDIR /src
COPY cobol/app.cbl .
RUN cobc -x -O3 -free -o ./app app.cbl
RUN ./app >> result.txt

# ==================================================
FROM base as scala
WORKDIR /src
COPY scala/app.scala .
RUN scala -nobootcp -nc app.scala >> result.txt

# ==================================================
FROM base as sqllite
WORKDIR /src
COPY sql-sqlite/app.sql .
RUN sqlite3 < app.sql >> result.txt

# ==================================================
FROM base as basic
WORKDIR /src
COPY basic/app.yab .
RUN yabasic app.yab >> result.txt

# ==================================================
FROM base as pascal
WORKDIR /src
COPY pascal/app.pas .
RUN fpc -Si -O3 app.pas
RUN ./app >> result.txt

# ==================================================
FROM gcc as nasm
WORKDIR /src
RUN apt-get update
RUN apt-get install -y nasm
COPY assembly/app.asm .
RUN nasm -f elf64 app.asm -o app.obj
RUN gcc -no-pie -o app app.obj
RUN ./app >> result.txt

# ==================================================
FROM node as node
WORKDIR /src
COPY nodejs/app.js .
RUN node app.js >> result.txt

# ==================================================
FROM gcc as gcc
WORKDIR /src
COPY c/app.c .
RUN gcc -O3 -o app app.c
RUN ./app >> result.txt

# ==================================================
FROM mcr.microsoft.com/dotnet/sdk:11.0 as dotnet-cs
WORKDIR /src
COPY csharp/csharp.csproj .
COPY csharp/Program.cs .
RUN dotnet build -c Release
RUN ./bin/Release/net11.0/csharp >> result.txt

# ==================================================
FROM python as python
WORKDIR /src
COPY python/app.py .
RUN python app.py >> result.txt

# ==================================================
FROM pypy as pypy
WORKDIR /src
COPY python/app.py .
RUN pypy app.py pypy >> result.txt

# ==================================================
FROM ruby as ruby
WORKDIR /src
COPY ruby/app.ru .
RUN ruby --jit app.ru >> result.txt

# ==================================================
FROM base as openjdk
WORKDIR /src
COPY java/app.java .
RUN java app.java openjdk >> result.txt

# ==================================================
FROM julia as julia
WORKDIR /src
COPY julia/app.jl .
RUN julia -O3 app.jl >> result.txt

# ==================================================
FROM golang as golang
WORKDIR /src
COPY golang/app.go app.go
RUN go build app.go
RUN ./app >> result.txt

# ==================================================
FROM rust as rust
WORKDIR /src
COPY rust/. .
RUN cargo run --release >> result.txt

# ==================================================
FROM r-base as r-base
WORKDIR /src
COPY r-lang/app.r app.r
RUN Rscript --no-echo app.r >> result.txt

# ==================================================
FROM zenika/kotlin as kotlin
WORKDIR /src
COPY kotlin/app.kt .
RUN kotlinc -d app.jar app.kt
RUN java -jar ./app.jar >> result.txt

# ==================================================
FROM dart as dart
WORKDIR /src
COPY dart/app.dart .
RUN dart compile exe -o app app.dart
RUN ./app >> result.txt

# ==================================================
FROM perl as perl
WORKDIR /src
COPY perl/app.pl .
RUN perl app.pl >> result.txt

# ==================================================
FROM swift as swift
WORKDIR /src
COPY swift/app.swift .
RUN swiftc -O -g app.swift
RUN ./app >> result.txt

# ==================================================
FROM intel/oneapi-hpckit:devel-ubuntu22.04 as intelfortran
WORKDIR /src
COPY fortran/app.f90 .
RUN ifort -O3 -o ./app app.f90
RUN ./app " - intel" >> result.txt

# ==================================================
FROM base
WORKDIR /app
COPY --from=nasm /src/result.txt ./nasm.txt
COPY --from=node /src/result.txt ./node.txt
COPY --from=gcc /src/result.txt ./gcc.txt
COPY --from=dotnet-cs /src/result.txt ./dotnet-cs.txt
COPY --from=python /src/result.txt ./python.txt
COPY --from=ruby /src/result.txt ./ruby.txt
COPY --from=openjdk /src/result.txt ./openjdk.txt
COPY --from=julia /src/result.txt ./julia.txt
COPY --from=fortran /src/result.txt ./fortran.txt
COPY --from=rust /src/result.txt ./rust.txt
COPY --from=golang /src/result.txt ./golang.txt
COPY --from=r-base /src/result.txt ./r-base.txt
COPY --from=open-cobol /src/result.txt ./open-cobol.txt
COPY --from=kotlin /src/result.txt ./kotlin.txt
COPY --from=dart /src/result.txt ./dart.txt
COPY --from=perl /src/result.txt ./perl.txt
COPY --from=scala /src/result.txt ./scala.txt
COPY --from=swift /src/result.txt ./swift.txt
COPY --from=lua /src/result.txt ./lua.txt
COPY --from=sqllite /src/result.txt ./sqllite.txt
COPY --from=basic /src/result.txt ./basic.txt
COPY --from=pascal /src/result.txt ./pascal.txt
COPY --from=pypy /src/result.txt ./pypy.txt
COPY --from=intelfortran /src/result.txt ./intelfortran.txt
RUN for result in ./*.txt; do \
        sum=$(sed -n '3{s/^[[:space:]]*//;s/[[:space:]]*$//;p;}' "$result"); \
        if [ "$sum" != "5000000050000000" ]; then \
            echo "Invalid sum in $result: expected 5000000050000000, got '$sum'" >&2; \
            exit 1; \
        fi; \
    done
ENTRYPOINT cp -r . /result
