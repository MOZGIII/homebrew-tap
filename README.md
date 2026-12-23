# homebrew-tap

A [Homebrew](https://brew.sh) tap: formulae for software that isn't in Homebrew's own
repositories.

```bash
brew install MOZGIII/tap/<formula>
```

That adds the tap and installs from it in one step. `brew tap MOZGIII/tap` adds it by itself.

## Formulae

| Formula | |
|---|---|
| [`git-reflector`](Formula/git-reflector.rb) | [git-reflector](https://github.com/MOZGIII/git-reflector), a git proxy for git over SSH that lets through only what you allow. For macOS on Apple silicon and for Linux. |

## How a formula is kept up to date

A formula here installs the binaries of a release, each with the checksum the release has for
it. The formula is written by hand but for its version and its checksums, which a workflow
writes in for a release:

- [`update git-reflector`](.github/workflows/update-git-reflector.yml) takes a release's tag,
  or the latest release if it is given none, downloads the `.sha256` files the release has
  beside its archives, writes the version and each archive's checksum into the formula, and
  commits it.

It is started by hand, from the Actions page, or by a release of git-reflector, which asks for
it with a dispatch. It reads nothing but what anyone can read of the release, and writes with
this repository's own token.

[`bump-formula`](.github/scripts/bump-formula) is what writes a release into a formula, and
runs by itself:

```bash
.github/scripts/bump-formula Formula/git-reflector.rb v1.2.3 <a directory with the .sha256 files>
```
