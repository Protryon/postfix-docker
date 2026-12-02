FROM debian:bookworm-slim AS installer
WORKDIR /runtime

RUN apt-get update && apt-get install dovecot-core=1:2.3.19.1+dfsg1-2.1+deb12u7 dovecot-imapd=1:2.3.19.1+dfsg1-2.1+deb12u7 dovecot-pgsql=1:2.3.19.1+dfsg1-2.1+deb12u7 dovecot-sieve=1:2.3.19.1+dfsg1-2.1+deb12u7 dovecot-managesieved=1:2.3.19.1+dfsg1-2.1+deb12u7 dovecot-lmtpd=1:2.3.19.1+dfsg1-2.1+deb12u7 ca-certificates curl net-tools procps -y && rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/sbin/dovecot", "-F"]