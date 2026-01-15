FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Update base system and install essential packages
RUN apt update && apt upgrade -y && \
    apt install -y \
    curl \
    wget \
    ca-certificates \
    gnupg \
    lsb-release \
    net-tools \
    unzip \
    htop \
    openssh-client \
    tzdata && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

# Set timezone
RUN ln -sf /usr/share/zoneinfo/UTC /etc/localtime

# Set working directory
WORKDIR /app

# Default command
CMD ["bash"]
