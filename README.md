<p align="center">
  <img src="docs/assets/logo.svg" height="160" alt="">
</p>

<h1 align="center">apt</h1>

<p align="center">
  A signed APT repository for Debian packages rebuilt for my homelab.
</p>

<p align="center">
  <a href="https://github.com/kyleseneker/apt/actions/workflows/publish.yml"><img src="https://github.com/kyleseneker/apt/actions/workflows/publish.yml/badge.svg" alt="publish"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/kyleseneker/apt" alt="license"></a>
</p>

<p align="center">
  <a href="https://kyle.seneker.io/apt/">Documentation</a> ·
  <a href="docs/setup.md">Setup</a> ·
  <a href="docs/publishing.md">Publishing</a> ·
  <a href="https://github.com/kyleseneker/homelab">Homelab</a>
</p>

---

Right now it has NUT, for trixie on amd64. It's served at <https://kyle.seneker.io/apt/>.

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
