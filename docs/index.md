# apt

A signed APT repository for Debian packages rebuilt for [my homelab](https://kyle.seneker.io/homelab/).

| Package | Version | Suite |
|---------|---------|-------|
| [`nut`](#nut) | `2.8.5-1~homelab13+2` | trixie, amd64 |

[Setup](setup.md) covers adding it to a Debian host.

## Signing key

[`kyleseneker-apt.asc`](https://kyle.seneker.io/apt/kyleseneker-apt.asc) has the fingerprint
`B043 D209 DC86 9A98 ABD2  A7E2 9CD2 4D1B 3352 E76B`.

## Packages

### nut

Debian's 2.8.5-1 rebuilt for trixie. 2.8.5 stops `usbhid-ups` reconnecting on transient USB I/O
errors ([homelab ADR-031](https://kyle.seneker.io/homelab/decisions/031-nut-backport/)).

It carries upstream
[edc06fb](https://github.com/networkupstools/nut/commit/edc06fb39435b892d5daeec53cb4845cb12d1d50),
which stops 2.8.5 accepting a truncated report descriptor.
