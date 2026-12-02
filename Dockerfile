FROM debian:trixie-slim AS installer
WORKDIR /runtime

RUN apt-get update && apt-get install postfix=3.10.13-0+deb13u1 postfix-pgsql=3.10.13-0+deb13u1 spamc=4.0.1-5 ca-certificates curl net-tools procps rsyslog -y && rm -rf /var/lib/apt/lists/*

COPY ./start.sh /runtime/start.sh
RUN chmod +x /runtime/start.sh

# debian-slim drops man pages, but `postfix set-permissions` chowns every
# $manpage_directory entry in postfix-files; create empty placeholders.
RUN grep -hE '^\$manpage_directory/' /etc/postfix/postfix-files /etc/postfix/postfix-files.d/* \
    | cut -d: -f1 | sed 's|^\$manpage_directory|/usr/share/man|' \
    | while read -r f; do mkdir -p "$(dirname "$f")" && touch "$f"; done

ENTRYPOINT ["/runtime/start.sh"]          
