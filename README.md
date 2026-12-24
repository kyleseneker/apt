# apt

A signed APT repository for Debian packages rebuilt for
[homelab](https://github.com/kyleseneker/homelab), served at
<https://kyle.seneker.io/apt/>. Right now that's NUT, for trixie on amd64.

- [Setup](https://kyle.seneker.io/apt/setup/) covers adding it to a Debian host.
- [Publishing](https://kyle.seneker.io/apt/publishing/) covers how packages are built and signed.

To preview the docs, run `make docs-serve`. `make docs` builds them and fails on a broken link. Both need Python 3.11
or later. Titles and headings in `docs/` use title case.
