# Setup

How to install packages from this repository on Debian trixie.

## Signing Key

Install the signing key and check its fingerprint,
`B043 D209 DC86 9A98 ABD2  A7E2 9CD2 4D1B 3352 E76B`:

```bash
sudo install -d -m 0755 /etc/apt/keyrings
sudo curl -fsSLo /etc/apt/keyrings/kyleseneker-apt.asc https://kyle.seneker.io/apt/kyleseneker-apt.asc
gpg --show-keys /etc/apt/keyrings/kyleseneker-apt.asc
```

## Source

Add the source in `/etc/apt/sources.list.d/kyleseneker.sources`:

```text
Types: deb
URIs: https://kyle.seneker.io/apt
Suites: trixie
Components: main
Signed-By: /etc/apt/keyrings/kyleseneker-apt.asc
```

## Pinning

Limit the repository to the packages you want from it in
`/etc/apt/preferences.d/kyleseneker`:

```text
Package: *
Pin: release o=kyleseneker
Pin-Priority: 1

Package: nut nut-client nut-server libupsclient7 libnutscan4
Pin: release o=kyleseneker
Pin-Priority: 500
```
