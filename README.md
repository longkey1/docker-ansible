# docker-ansible

## Image updates

The image is rebuilt every Sunday at 00:00 JST. The workflow publishes `latest` and a tag such as `X.Y.Z` based on the installed Ansible package version. The tag uses the Ansible distribution version printed by `dpkg-query`, while `ansible --version` reports the ansible-core version.

---

auto updated: 2026-11-30T09:14:20+09:00
