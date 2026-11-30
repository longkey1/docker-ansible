# docker-ansible

## Overview

Run Ansible ad hoc commands and playbooks in a Debian-based container.

## Image

The image is published to GitHub Container Registry for `linux/amd64` and `linux/arm64`.

```sh
docker pull ghcr.io/longkey1/ansible:latest
```

## Usage

```sh
docker run --rm ghcr.io/longkey1/ansible:latest ansible localhost -i localhost, -c local -m ansible.builtin.ping
```

To work with files in the current directory, mount it at `/work` and pass your host user and group IDs so files created by the container are accessible on the host.

```sh
docker run --rm -v "$PWD:/work" -w /work \
  -e LOCAL_UID="$(id -u)" -e LOCAL_GID="$(id -g)" \
  ghcr.io/longkey1/ansible:latest ansible-playbook -i inventory.ini site.yml
```

## Tags and updates

- `latest` is the current image.
- `X.Y.Z` matches the installed Ansible distribution package version. The `ansible --version` command reports the ansible-core version.

Scheduled builds run every Sunday at 00:00 JST.
