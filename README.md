<p align="center">
  <img src="docs/assets/logo.svg" height="160" alt="">
</p>

<h1 align="center">apt</h1>

<p align="center">
  A signed APT repository for Debian packages rebuilt for my homelab.
</p>

<p align="center">
  <a href="https://github.com/kyleseneker/apt/actions/workflows/publish.yml"><img src="https://github.com/kyleseneker/apt/actions/workflows/publish.yml/badge.svg" alt="Publish"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/kyleseneker/apt" alt="License"></a>
</p>

<p align="center">
  <a href="https://kyle.seneker.io/apt/">Documentation</a> ·
  <a href="docs/setup.md">Setup</a> ·
  <a href="docs/publishing.md">Publishing</a> ·
  <a href="https://github.com/kyleseneker/homelab">Homelab</a>
</p>

---

Right now it has NUT, for trixie on amd64. It's served at <https://kyle.seneker.io/apt/>.

## Quick Start

On Debian trixie, add the signing key and the source:

```bash
sudo install -d -m 0755 /etc/apt/keyrings
sudo curl -fsSLo /etc/apt/keyrings/kyleseneker-apt.asc https://kyle.seneker.io/apt/kyleseneker-apt.asc
sudo tee /etc/apt/sources.list.d/kyleseneker.sources > /dev/null <<'EOF'
Types: deb
URIs: https://kyle.seneker.io/apt
Suites: trixie
Components: main
Signed-By: /etc/apt/keyrings/kyleseneker-apt.asc
EOF
sudo apt update
```

[Setup](docs/setup.md) has the key's fingerprint to check, and the pinning that keeps apt to the packages you want.

## Documentation

| Document | Description |
|----------|-------------|
| [Setup](docs/setup.md) | Adding the repository to a Debian host |
| [Publishing](docs/publishing.md) | How packages are built and signed, and how the docs get published |

## Contributing

To preview the docs, run `make docs-serve`. `make docs` builds them and fails on a broken link. Both need Python 3.11
or later. Titles and headings in `docs/` use title case.

## License

[MIT](LICENSE)
