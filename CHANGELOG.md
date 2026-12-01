# Changelog

Packaging changes in this tap. Each CLI release (`crossly-v…`, `crossly-buyer-v…`) is a
[GitHub Release](https://github.com/crossly-dev/homebrew-tap/releases); what changed in the CLI itself is in its npm
package and [crossly-dev/crossly-cli](https://github.com/crossly-dev/crossly-cli).

## Unreleased

- Single-file executables of `@crossly/cli` (`crossly`) and `@crossly/buyer-cli` (`crossly-buyer`) for linux-x64,
  linux-arm64, darwin-x64, darwin-arm64 and windows-x64, compiled with Bun 1.4.5 natively on each OS and verified
  there against the npm package run by Node.
- `--version` answered by the packaging entry point with the npm version (`@crossly/cli` has no `--version` flag).
- Homebrew formulae, Scoop manifests (bucket in this repo) and winget manifests rendered from the releases; install
  tested with `brew` on macOS arm64/Intel and Linux and with `scoop` on Windows.
- SHA256SUMS and SLSA build provenance for every archive.
- Chocolatey packages `crossly` and `crossly-buyer` (download-on-install from the release zip, SHA256-checked),
  rendered with the other manifests and pushed to the community repository by the release workflow
  (`vars.PUBLISH_CHOCO`, secret `CHOCO_API_KEY`; `choco_only` dispatch pushes the current releases).
- Snaps `crossly` and `crossly-buyer` (core24, strict, amd64 + arm64) from the release tarballs, rendered with the
  other manifests, built and install-tested by CI on every push, and published to the Snap Store's stable channel by
  the release workflow (`vars.PUBLISH_SNAP`, secret `SNAPCRAFT_STORE_CREDENTIALS`; `snap_only` dispatch publishes the
  current releases).
