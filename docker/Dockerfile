FROM alpine:latest

RUN apk add --no-cache bash netcat-openbsd

WORKDIR /app

COPY listener.sh .

RUN chmod +x listener.sh

EXPOSE 8000

ENTRYPOINT ["./listener.sh"]


# alpine → image  small & fast
# apk → package manager for alpine
# netcat-openbsd → netcat for alpine
# ENTRYPOINT → container start = script start
