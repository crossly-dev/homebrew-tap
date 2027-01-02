<p align="center">
  <a href="https://crossly.net"><img src="https://crossly.net/logo.png" alt="Crossly" height="64"></a>
</p>
<h1 align="center">Crossly tap</h1>
<p align="center">The Crossly command-line tools as single-file executables, for Homebrew, Scoop, Chocolatey, winget and Snap.</p>
<p align="center">
  <a href="https://crossly.net"><img src="https://raw.githubusercontent.com/crossly-dev/.github/main/badges/official-sdk.svg" alt="Official Crossly SDK" height="28"></a><br>
  <a href="https://github.com/crossly-dev/homebrew-tap/actions/workflows/ci.yml"><img src="https://github.com/crossly-dev/homebrew-tap/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="https://github.com/crossly-dev/homebrew-tap/actions/workflows/install-test.yml"><img src="https://github.com/crossly-dev/homebrew-tap/actions/workflows/install-test.yml/badge.svg" alt="install-test"></a>
  <a href="https://github.com/crossly-dev/homebrew-tap/blob/main/LICENSE"><img src="https://img.shields.io/github/license/crossly-dev/homebrew-tap" alt="License"></a>
</p>
<p align="center">
  <a href="https://crossly.net/docs">Docs</a> ·
  <a href="https://crossly.net/docs/api-cli">Guide</a> ·
  <a href="https://crossly.net/register">Free account</a> ·
  <a href="https://github.com/crossly-dev">All Crossly repos</a>
</p>

## Quick start

**Homebrew** (macOS Apple silicon + Intel, Linux x64 + arm64):

```sh
brew install crossly-dev/tap/crossly
brew install crossly-dev/tap/crossly-buyer
```

**Scoop** (Windows x64). The bucket is this same repository:

```powershell
scoop bucket add crossly https://github.com/crossly-dev/homebrew-tap
scoop install crossly/crossly
scoop install crossly/crossly-buyer
```

**Chocolatey** (Windows x64), once the community moderators approve each version:

```powershell
choco install crossly
choco install crossly-buyer
```

**Snap** (Linux x64 + arm64), once the snaps are published to the Snap Store:

```sh
sudo snap install crossly
sudo snap install crossly-buyer
```

**Direct download**: every [release](https://github.com/crossly-dev/homebrew-tap/releases) has
`crossly-<version>-<os>-<arch>.tar.gz` (`.zip` for Windows) for `darwin-arm64`, `darwin-x64`, `linux-x64`,
`linux-arm64` and `windows-x64`, plus `SHA256SUMS`.

```sh
v=0.2.0; curl -fsSL "https://github.com/crossly-dev/homebrew-tap/releases/download/crossly-v$v/crossly-$v-linux-x64.tar.gz" | tar xz crossly
./crossly --version
```

**npm** (needs Node 18+): `npm install -g @crossly/cli`. Same CLI; the binaries here are built from exactly that
package.

Then `crossly login` (or set `CROSSLY_PAT`) and `crossly --help`.

## Desktop app

The Crossly seller desktop app (Windows 10/11 64-bit, and Linux x64) and, on Linux, the buyer app Crossly Shop are packaged here too. Its installers are built and released on
[crossly-dev/crossly-releases](https://github.com/crossly-dev/crossly-releases); this repo only holds the manifests,
written by [`scripts/render-desktop.mjs`](https://github.com/crossly-dev/homebrew-tap/blob/main/scripts/render-desktop.mjs) from the newest `desktop-v<version>` release.

**Scoop**:

```powershell
scoop bucket add crossly https://github.com/crossly-dev/homebrew-tap
scoop install crossly/crossly-desktop
```

**Chocolatey**, once the community moderators approve each version: `choco install crossly-desktop`

**winget**, once the manifest is merged into microsoft/winget-pkgs: `winget install Crossly.Desktop`

**Linux** (x64): the seller app `crossly` and the buyer app Crossly Shop, `crossly-shop`. Each release on crossly-releases
(`desktop-v<version>`, `shop-desktop-v<version>`) has a `.deb`, an `.rpm` and an AppImage, built on Ubuntu 22.04 (glibc 2.35 or
newer: Ubuntu 22.04, Debian 12, Fedora 36 and later).

The signed package repository (key `58BC 8BD9 DC1C D04E 3CF6 58BA 5B28 86E7 A393 1432`) keeps them updated with the rest of the system:

```sh
# Ubuntu, Debian, Mint
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://cdn.crossly.net/linux/crossly-archive-keyring.gpg | sudo tee /etc/apt/keyrings/crossly.gpg > /dev/null
echo 'deb [arch=amd64 signed-by=/etc/apt/keyrings/crossly.gpg] https://cdn.crossly.net/linux/apt stable main' | sudo tee /etc/apt/sources.list.d/crossly.list
sudo apt update && sudo apt install crossly        # and/or crossly-shop

# Fedora, RHEL, openSUSE
sudo curl -fsSL -o /etc/yum.repos.d/crossly.repo https://cdn.crossly.net/linux/rpm/crossly.repo
sudo dnf install crossly                             # and/or crossly-shop
```

**Arch Linux**: [`aur/crossly-desktop-bin`](https://github.com/crossly-dev/homebrew-tap/tree/main/aur/crossly-desktop-bin) and
[`aur/crossly-shop-bin`](https://github.com/crossly-dev/homebrew-tap/tree/main/aur/crossly-shop-bin) are the `PKGBUILD`s (they
repackage the `.deb`). Until they are on the AUR: download the folder and run `makepkg -si` in it.

**Snap**: [`snap/crossly-desktop`](https://github.com/crossly-dev/homebrew-tap/tree/main/snap/crossly-desktop) and
[`snap/crossly-shop`](https://github.com/crossly-dev/homebrew-tap/tree/main/snap/crossly-shop) build the snaps from the same `.deb`s;
`sudo snap install crossly-desktop` / `crossly-shop` work once they are published to the Snap Store.

Every Linux package is installed and started on each change by the
[desktop workflow](https://github.com/crossly-dev/homebrew-tap/actions/workflows/desktop.yml). A macOS build and its Homebrew
cask are not released yet.

**Direct download**: [crossly.net/downloads](https://crossly.net/downloads).

The [`desktop` workflow](https://github.com/crossly-dev/homebrew-tap/blob/main/.github/workflows/desktop.yml) installs each package for real on a clean Windows runner
(Scoop: install, start the app, uninstall; Chocolatey: pack, install from the local `.nupkg`, uninstall), re-renders
the manifests daily, and pushes the Chocolatey package on dispatch with `publish_choco`. There is no macOS or Linux
package yet: the app is released for Windows only.

## Overview

The [Crossly](https://crossly.net) command-line tools as single-file executables: no Node.js needed.

| command | npm package | for |
|---|---|---|
| `crossly` | [`@crossly/cli`](https://www.npmjs.com/package/@crossly/cli) | your store: listings, crossposting, inventory, orders (a seller token) |
| `crossly-buyer` | [`@crossly/buyer-cli`](https://www.npmjs.com/package/@crossly/buyer-cli) | shopping: cart, orders, wishlists, offers, cashback (a buyer token) |

## Verify a download

```sh
gh attestation verify crossly-0.2.0-darwin-arm64.tar.gz --repo crossly-dev/homebrew-tap
sha256sum -c SHA256SUMS --ignore-missing
```

The attestation proves the archive was built by this repository's
[release workflow](https://github.com/crossly-dev/homebrew-tap/blob/main/.github/workflows/release.yml) on GitHub-hosted runners, from the commit it names.

## How releases happen

A [daily workflow](https://github.com/crossly-dev/homebrew-tap/blob/main/.github/workflows/release.yml) (also on dispatch):

1. **Check npm.** For each CLI in [`tools.json`](https://github.com/crossly-dev/homebrew-tap/blob/main/tools.json), npm's `latest` version without a `<name>-v<version>`
   release here gets built.
2. **Build natively, per target.** On `ubuntu-latest` (linux-x64), `ubuntu-24.04-arm` (linux-arm64), `macos-15-intel`
   (darwin-x64), `macos-latest` (darwin-arm64) and `windows-latest` (windows-x64): install the package from npm,
   `bun build --compile` it, ad-hoc codesign on macOS, then **run it on that OS**: `--version` must print the npm
   version and `--help` must print exactly what the npm package prints under Node, with the same exit code.
3. **Release.** `SHA256SUMS`, SLSA build provenance for every archive (`actions/attest-build-provenance`), and a
   GitHub Release.
4. **Manifests.** [`scripts/render-manifests.mjs`](https://github.com/crossly-dev/homebrew-tap/blob/main/scripts/render-manifests.mjs) writes `Formula/*.rb`,
   `bucket/*.json` and `winget/manifests/…` from the releases and commits them.
5. **Install test.** [`install-test.yml`](https://github.com/crossly-dev/homebrew-tap/blob/main/.github/workflows/install-test.yml) installs from this repo on GitHub the way
   users do (`brew install` on macOS arm64, macOS Intel and Linux; `scoop install` on Windows) and runs the CLIs.

### Why one repo for Homebrew and Scoop

Every step uses only this repository's own `GITHUB_TOKEN`: it can create releases and push commits **here**, but
not to any other repository. A separate `crossly-dev/scoop-bucket` repo would need a stored personal access token or
a GitHub App key to update from this workflow (or a second, duplicated build pipeline). Scoop reads manifests from a
`bucket/` directory of any git repository, and Homebrew reads `Formula/` from a repo named `homebrew-<tap>`, so
both live here and no long-lived credential exists anywhere.

## winget

The manifests in [`winget/manifests/`](https://github.com/crossly-dev/homebrew-tap/tree/main/winget/manifests) are generated for each release but submitted by hand,
because a submission is a pull request to [microsoft/winget-pkgs](https://github.com/microsoft/winget-pkgs) from a
fork, which needs a personal token this repo deliberately does not hold:

```powershell
winget install wingetcreate
wingetcreate submit --token <your GitHub token> winget/manifests/c/Crossly/CLI/0.2.0
# or validate first
winget validate --manifest winget/manifests/c/Crossly/CLI/0.2.0
```

Package identifiers: `Crossly.CLI` (`crossly`) and `Crossly.BuyerCLI` (`crossly-buyer`). Once merged:
`winget install Crossly.CLI`.

## Chocolatey

[`chocolatey/<name>/`](https://github.com/crossly-dev/homebrew-tap/tree/main/chocolatey) holds a download-on-install package per CLI (nuspec + `tools/chocolateyinstall.ps1`
with the release zip's URL and SHA256; no binary is embedded), rendered from the releases like the other manifests.
When the repository variable `PUBLISH_CHOCO` is `true`, the release workflow packs each newly released CLI on
`windows-latest`, installs it from the local `.nupkg` and checks `--version`, then pushes it to
[community.chocolatey.org](https://community.chocolatey.org/packages/crossly) with the `CHOCO_API_KEY` secret.
Every version then goes through Chocolatey's automated validation and verification and a human moderator before it is
listed. To push the current releases without building: run the release workflow with `choco_only`.

## Snap

[`snap/<name>/snapcraft.yaml`](https://github.com/crossly-dev/homebrew-tap/tree/main/snap) packages each CLI for the [Snap Store](https://snapcraft.io) (`base: core24`,
strict confinement with the `network` and `home` plugs, amd64 and arm64). The dump part unpacks the release's
`linux-x64` / `linux-arm64` tarball and checks its SHA256; it is rendered from the releases like the other manifests.
[`ci.yml`](https://github.com/crossly-dev/homebrew-tap/blob/main/.github/workflows/ci.yml) builds every snap on both architectures on each push, installs it and runs
`--version` and `--help`; nothing is published from CI.

When the repository variable `PUBLISH_SNAP` is `true`, the release workflow builds, install-tests and publishes each
newly released CLI to the `stable` channel with the `SNAPCRAFT_STORE_CREDENTIALS` secret. To publish the current
releases without building: run the release workflow with `snap_only`. One-time setup: register the names
`crossly` and `crossly-buyer` in the Snap Store (`snapcraft register <name>`), export credentials with
`snapcraft export-login --snaps crossly,crossly-buyer --acls package_access,package_push,package_update,package_release -`
into the `SNAPCRAFT_STORE_CREDENTIALS` secret, then set `PUBLISH_SNAP` to `true`.

## Layout

| path | |
|---|---|
| `tools.json` | the CLIs and the five targets (runner, bun target, archive type) |
| `scripts/check-npm.mjs` | which npm versions are not released yet |
| `scripts/build.mjs` | install from npm, compile, sign, verify against Node, archive |
| `scripts/render-manifests.mjs` | Homebrew formulae, Scoop, winget, Chocolatey and Snap manifests from the releases |
| `scripts/render-desktop.mjs` | the desktop app's Scoop, winget, Chocolatey, snap, AUR and cask manifests, from crossly-releases |
| `scripts/linux-launch-test.sh` | starts the desktop app without a screen and checks its window (used by `desktop.yml`) |
| `Formula/`, `bucket/`, `winget/`, `chocolatey/`, `snap/`, `aur/` | generated; edits are overwritten by the next release |

The CLIs' source is [crossly-dev/crossly-cli](https://github.com/crossly-dev/crossly-cli); report CLI bugs there and
packaging bugs here. Security reports:
[private vulnerability reporting](https://github.com/crossly-dev/homebrew-tap/security/advisories/new).

## Links

- [Create a free Crossly account](https://crossly.net/register)
- [CLI guide](https://crossly.net/docs/api-cli)
- [All Crossly developer tools](https://github.com/crossly-dev)

## License

[MIT](https://github.com/crossly-dev/homebrew-tap/blob/main/LICENSE)

---

<p align="center">
  <a href="https://crossly.net"><img src="https://raw.githubusercontent.com/crossly-dev/.github/main/badges/crossly.svg" alt="Crossly"></a>
</p>
<p align="center">
  <b>Crossly</b>: list once, sell everywhere.<br>
  <a href="https://crossly.net">Website</a> · <a href="https://crossly.net/docs">API docs</a> · <a href="https://github.com/crossly-dev/crossly-sdk">SDK</a> · <a href="https://github.com/crossly-dev/crossly-cli">CLI</a> · <a href="https://github.com/crossly-dev/crossly-mcp">MCP</a> · <a href="https://github.com/crossly-dev">All repos</a>
</p>
