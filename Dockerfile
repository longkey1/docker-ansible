# check=skip=InvalidDefaultArgInFrom

# BASE_IMAGE is required and comes from .base-image/Dockerfile.
ARG BASE_IMAGE
FROM ${BASE_IMAGE}

# Fix frontend not set error
ARG DEBIAN_FRONTEND=noninteractive

# Install the Debian Ansible distribution, including its bundled collections.
RUN apt-get update && apt-get install -y gosu ansible \
    && rm -rf /var/lib/apt/lists/*

# Make working directory
ENV WORK_DIR=/work
RUN mkdir ${WORK_DIR}

# Set Entrypoint
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# Confirm the packaged CLI and the collections used by this image are available.
RUN ansible --version && \
    ansible-doc -t module ansible.posix.authorized_key community.general.ini_file >/dev/null
