# Use latest Ubuntu LTS
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Update and install required packages
RUN apt-get update && \
    apt-get install -y \
    shellinabox \
    sudo \
    curl \
    wget \
    ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Set root password (used only by shellinabox web login)
RUN echo "root:root" | chpasswd

# Expose ShellInABox web terminal port
EXPOSE 4200

# Start ShellInABox (NO systemd)
CMD ["/usr/bin/shellinaboxd", "-t", "-s", "/:LOGIN"]
