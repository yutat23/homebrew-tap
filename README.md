# homebrew-tap

Personal Homebrew tap for CLI tools.

## coe

[coe](https://github.com/yutat23/coe) is a TCP socket tool for interactive server and client testing.

```bash
brew tap yutat23/tap
brew trust --formula yutat23/tap/coe
brew install yutat23/tap/coe
```

## lsoff has moved to Homebrew Core

Install [lsoff](https://formulae.brew.sh/formula/lsoff) directly from Homebrew. No tap or trust command is needed.

```bash
brew install lsoff
```

If you installed lsoff from this tap, run `brew update` to switch to `homebrew/core`. Run `brew upgrade lsoff` if you also want to update the installed version. You can keep this tap for coe.
