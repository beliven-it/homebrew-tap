# Beliven Homebrew Tap

macOS Homebrew formulas to install Beliven open source software, and casks that mirror third-party tools.

## Usage

Add tap with:

```bash
  brew tap beliven-it/tap
```

## Teleport

`Casks/teleport-suite@<major>.rb` and `Casks/teleport-connect@<major>.rb` mirror the upstream casks pinned to one major each. The [`teleport-casks`](.github/workflows/teleport-casks.yml) workflow merges a new minor or patch on its own once signature, `brew style` and `brew audit` pass, and opens a pull request, reviewed by the users in the `BUMP_REVIEWERS` repository variable, when a new major is released. Closing a new-major pull request without merging it stops the workflow from proposing that major again.

To retire a major, delete its casks. Leave its token in the other casks' `conflicts_with`, so it keeps blocking installs next to the remaining copies.
