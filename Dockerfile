FROM alpine:3.20

RUN apk add --no-cache bash coreutils procps

COPY drone-ci-server-checks.sh /usr/local/bin/drone-ci-server-checks
RUN chmod +x /usr/local/bin/drone-ci-server-checks

ENTRYPOINT ["/usr/local/bin/drone-ci-server-checks"]
