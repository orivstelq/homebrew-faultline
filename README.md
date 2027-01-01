# Faultline Homebrew tap

This tap distributes Faultline v0.3.0 using the [official release](https://github.com/orivstelq/Faultline/releases/tag/v0.3.0).

```sh
brew tap orivstelq/faultline
brew install orivstelq/faultline/faultline
faultline version
brew test orivstelq/faultline/faultline
```

Linux AMD64 and ARM64 use the published native archives and per-platform release manifest digests. macOS builds from the exact stable GitHub source commit with Go; the standalone macOS qualification archives remain excluded from public distribution pending Developer ID signing and notarization. Reinstallation uses `brew reinstall orivstelq/faultline/faultline`. To select the previous v0.2.0 on macOS, use the official versioned Go source installation to an isolated GOBIN; on Linux use the verified previous release archive.

The [documentation and examples](https://faultline.sidbajoji.dev/) cover bounded loopback scenarios, required gates and offline reports. For maintenance, review the new stable release manifest and source-archive SHA-256 before updating the formula. Validate the platform-specific declared checksums and run the formula test on matching native hosts.

The public tap's functional installation and reinstall tests passed on Apple Silicon and Intel macOS standard hosted runners. Homebrew no longer supplies Intel macOS bottles and treats Intel as a low-support configuration; a fresh install can require a lengthy Go source build. See [Homebrew's platform support tiers](https://docs.brew.sh/Support-Tiers). The versioned Go source installation of Faultline itself also passed independently on Intel.
