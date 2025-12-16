ARG RENOVATE_VERSION=42.58.3

FROM ghcr.io/renovatebot/renovate:${RENOVATE_VERSION}

# Changes to the certificate authority require root permissions
USER root

# Download and install root CA
ARG REMOTE_CA=
ADD --chmod=644 ${REMOTE_CA} /usr/local/share/ca-certificates/ca.crt
RUN update-ca-certificates

# Change back to the Ubuntu user
USER 1000

# Some tools come with their own certificate authority stores and thus need to trust the self-signed certificate or the entire OS store explicitly.
# This list is _not_ comprehensive and other tools may require further configuration.
#
# Node
ENV NODE_EXTRA_CA_CERTS=/usr/local/share/ca-certificates/ca.crt
# Python
#RUN pip config set global.cert /etc/ssl/certs/ca-certificates.crt
ENV REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
# OpenSSL
ENV SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
