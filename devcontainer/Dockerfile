# Multi-stage build für Java + Node.js Development
FROM mcr.microsoft.com/devcontainers/base:jammy

# Installiere Java 17
RUN apt-get update && apt-get install -y \
    openjdk-21-jdk \
#    maven \
    && rm -rf /var/lib/apt/lists/*

# Installiere Node.js 18
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get install -y nodejs

# Installiere zusätzliche Tools
RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    unzip \
    vim \
    nano \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Setze JAVA_HOME
ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
ENV PATH=$JAVA_HOME/bin:$PATH

# Erstelle Arbeitsverzeichnis
WORKDIR /workspace

# Installiere globale npm packages
RUN npm install -g \
    nodemon \
    typescript \
    ts-node \
    @types/node \
    eslint \
    prettier

# User setup für VS Code (User existiert bereits im Base Image)
RUN usermod -aG sudo vscode \
    && echo "vscode ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER vscode

# Setze Git safe directory
RUN git config --global --add safe.directory /workspace