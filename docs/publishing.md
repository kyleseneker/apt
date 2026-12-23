# Publishing

How packages and these docs get here.

## Packages

- `packages/<name>/build.sh` rebuilds a Debian source package in a `debian:trixie`
  container. `dget` verifies the source package's signature against the Debian keyring.
  `version.env` sets the Debian version and the local revision. Upstream fixes that are
  not released yet go in `packages/<name>/patches/` and are added to the Debian patch
  series.
- A push to `main` builds any package whose version is not published yet.
  `scripts/update-repo.sh` adds it to `pool/`, regenerates the indexes and signs
  `InRelease` and `Release.gpg`. The workflow commits the result to `gh-pages`.
- A published file is never replaced. Change `LOCAL_REVISION` to publish a new build.
- The signing key is ed25519 and expires on 2031-11-13. The private key is the
  `APT_SIGNING_KEY` Actions secret.

## Docs

These pages are built with MkDocs from `docs/`. After the packages are published, the workflow
builds them and copies them to `gh-pages` with `scripts/update-docs.sh`. It replaces the
old pages and leaves `dists/`, `pool/` and the signing key alone.
