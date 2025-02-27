FROM ubuntu:24.04

# Set non-interactive mode to avoid prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update package list and install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    jq \
    gnuplot \
    gawk \
    nano \
    curl \
    wget \
    git \
    csvkit \
    xmlstarlet \
    && rm -rf /var/lib/apt/lists/*

# Create a workdir
RUN mkdir /workdir
WORKDIR /workdir

# Set default command to bash
CMD ["/bin/bash"]

