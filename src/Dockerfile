FROM ubuntu:22.04

# If you need a corporate proxy for the build, pass it with:
#   docker build --build-arg http_proxy=http://your.proxy:port ...
ARG http_proxy="http://10.100.254.219:3128"
ARG https_proxy="http://10.100.254.219:3128"

ENV http_proxy=${http_proxy}
ENV https_proxy=${https_proxy}

ENV DEBIAN_FRONTEND=noninteractive
ENV WINEARCH=win32
ENV WINEPREFIX=/home/user/.wine

# Install Dependencies
RUN dpkg --add-architecture i386 && apt-get update && apt-get install -y \
    wine64 wine32 winetricks xvfb psmisc \
    libgl1:i386 && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Create User with no root permissions
RUN useradd -m user && mkdir -p /home/user/.wine && chown -R user:user /home/user
USER user
WORKDIR /home/user

# Illustrator Dependencies
RUN winetricks -q gdiplus msxml6

COPY IllustratorCC17 /app/IllustratorCC17
COPY src/start.sh /home/user/start.sh

CMD ["/bin/bash", "/home/user/start.sh"]
