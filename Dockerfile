FROM ubuntu:24.04
LABEL org.opencontainers.image.source=https://github.com/Rajarajeshwari12/wisecow
RUN apt-get update && apt-get install -y fortune-mod cowsay netcat-openbsd
ENV PATH="/usr/games:${PATH}"
WORKDIR /app
COPY wisecow.sh .
RUN chmod +x wisecow.sh
CMD ["./wisecow.sh"]
