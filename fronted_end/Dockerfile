# Use a slim base image
FROM debian:bullseye-slim
 
# Install system dependencies
RUN apt-get update && apt-get install -y \
curl unzip git xz-utils zip libglu1-mesa \
 && rm -rf /var/lib/apt/lists/*
 
# Install Flutter SDK
ENV FLUTTER_VERSION=3.24.0
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter \
 && cd /usr/local/flutter \
 && git checkout $FLUTTER_VERSION
 
# Add Flutter to PATH
ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"
 
# Pre-download dependencies
RUN flutter doctor -v
 
# Set working directory
WORKDIR /app
 
CMD ["bash"]