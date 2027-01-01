# homebrew-tap

A [Homebrew](https://brew.sh) tap: formulae for software that isn't in Homebrew's own
repositories.

```bash
brew install MOZGIII/tap/<formula>
```

That adds the tap and installs from it in one step. `brew tap MOZGIII/tap` adds it by itself.
An app is a cask:

```bash
brew install --cask MOZGIII/tap/<cask>
```

## Formulae

| Formula | |
|---|---|
| [`git-reflector`](Formula/git-reflector.rb) | [git-reflector](https://github.com/MOZGIII/git-reflector), a git proxy for git over SSH that lets through only what you allow. For macOS on Apple silicon and for Linux. |
| [`github-reflector`](Formula/github-reflector.rb) | [github-reflector](https://github.com/MOZGIII/github-reflector), a gateway for the `gh` CLI that lets through only what you allow. For macOS on Apple silicon and for Linux. |

## Casks

| Cask | |
|---|---|
| [`git-reflector-swift-ui`](Casks/git-reflector-swift-ui.rb) | [Git Reflector](https://github.com/MOZGIII/git-reflector-swift-ui), a native app for git-reflector: its transfers, prompts, unknown keys and metrics. For macOS 27 or later on Apple silicon. Installs the `git-reflector` formula with it. Not signed by a developer Apple knows, so macOS asks before it starts it the first time. |

## How a formula is kept up to date

A formula here installs the binaries of a release, each with the checksum the release has for
it. The formula is written by hand but for its version and its checksums, which a workflow
writes in for a release:

- [`update formula`](.github/workflows/update-formula.yml) takes a formula's name and a
  release's tag, or the latest release if it is given none. The releases are those of the
  repository the formula has as its homepage. It downloads the `.sha256` files the release has
  beside its archives, writes the version and each archive's checksum into the formula, and
  commits it.

It is started by hand, from the Actions page, or by a release of what the formula installs,
which asks for it with a dispatch. It reads nothing but what anyone can read of the release, and
writes with this repository's own token.

A release asks with a token that [Octo STS](https://github.com/octo-sts/app) gives its workflow
for the run, in exchange for the workflow's own identity: no token or key is kept in the
project's repository. Who may ask, and for what, is said here, in
[`.github/chainguard/`](.github/chainguard), a file to a project: the project's release
workflow, for a version's tag, may start workflows in this repository and do nothing else.

[`bump-formula`](.github/scripts/bump-formula) is what writes a release into a formula, and
runs by itself:

```bash
.github/scripts/bump-formula Formula/git-reflector.rb v1.2.3 <a directory with the .sha256 files>
```

A cask is kept up to date the same way, by the same workflow, which takes a cask's name as it
does a formula's: a cask installs the app of a release, from a `.zip` with its `.sha256` beside
it.

## Adding a formula

A project that releases archives of its binaries, each with a `.sha256` beside it, gets a file
in `Formula/` and a row above. The formula has the project's repository as its `homepage`, a
`version`, and for each archive a `url` that names it with a `sha256` after it; the workflow
finds the rest.

## Adding a cask

A project that releases its app in a `.zip`, with a `.sha256` beside it, gets a file in `Casks/`
and a row above. The cask has the project's repository as its `homepage`, a `version`, a
`sha256`, and a `url` that names the zip; where the zip's name has the version in it, the `url`
has `#{version}` there.
