# apt

A signed APT repository for Debian packages rebuilt for
[homelab](https://github.com/kyleseneker/homelab), served at
<https://kyle.seneker.io/apt/>. Right now that's NUT, for trixie on amd64.

- [Setup](https://kyle.seneker.io/apt/setup/) covers adding it to a Debian host.
- [Publishing](https://kyle.seneker.io/apt/publishing/) covers how packages are built and signed.

To preview the docs, with Python 3.11 or later:

```bash
python3 -m venv .docs-venv
.docs-venv/bin/pip install -r docs-requirements.txt
.docs-venv/bin/mkdocs serve
```
