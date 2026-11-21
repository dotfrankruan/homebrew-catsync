# Homebrew tap for CatSync

CatSync is a command-line tool that moves large file trees (or a single file)
between your machine and a remote host over SSH, in either direction. It plans
the transfer file by file, runs small files in parallel batches and large files
over several SFTP streams, never overwrites an existing destination file, and
resumes interrupted transfers from where they stopped.

- Project: <https://github.com/dotfrankruan/CatSync>
- Documentation: <https://github.com/dotfrankruan/CatSync/blob/main/docs/usage.md>
- License: AGPL-3.0-only

## Install

```sh
brew install dotfrankruan/catsync/catsync
```

Or tap first, then install:

```sh
brew tap dotfrankruan/catsync
brew install catsync
```

The fully-qualified command above auto-taps this repository and needs no trust
step. If you tap first and install by short name, recent Homebrew versions ask
you to trust the third-party tap before loading a formula from it:

```sh
brew tap dotfrankruan/catsync
brew trust dotfrankruan/catsync   # trusts this tap (all formulae in it)
brew install catsync
```

`dotfrankruan/catsync` is the tap name; Homebrew maps it to this repository
(`homebrew-catsync`). `brew trust --formula dotfrankruan/catsync/catsync`
trusts only the catsync formula instead of the whole tap.

## Upgrade

```sh
brew upgrade catsync
```

## What the formula installs

The prebuilt archive published for the current CatSync release: the same
binaries the project's release workflow builds for `linux/amd64`,
`linux/arm64`, `darwin/amd64`, and `darwin/arm64`, with the release's
`SHA-256` pinned in the formula.

`v0.1.0` contains only `catsync`. Releases after it also contain `catsyncd`,
the opt-in one-shot daemon agent, and the formula installs both binaries from
the same archive. Installing `catsyncd` locally does not install or copy
anything on remote hosts: `catsync --transport daemon` requires you to install
`catsyncd` there yourself and never does it for you.

## Requirements

At runtime CatSync drives the system `ssh` and `rsync` from your `PATH`; both
are ordinary Homebrew/macOS tools. `catsync doctor` reports what it finds.

## Notes

The formula installs the prebuilt archive published for each CatSync release and
verifies its SHA-256. The archives are built by the project's release workflow
for linux/amd64, linux/arm64, darwin/amd64, and darwin/arm64.
