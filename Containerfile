FROM ubuntu:noble

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y build-essential curl git openjdk-25-jre-headless zip zsh && \
    apt-get clean

RUN useradd -m minecraft

USER minecraft

WORKDIR /home/minecraft

ENV PATH="$PATH:/home/minecraft/.local/bin"

COPY ./bin/ .local/bin/

CMD exec entrypoint
