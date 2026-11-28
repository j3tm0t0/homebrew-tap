# j3tm0t0/homebrew-tap

Personal Homebrew tap.

## Usage

```sh
brew install j3tm0t0/tap/mac-fan
brew install j3tm0t0/tap/pix68kcli
brew install j3tm0t0/tap/sesstok
brew install j3tm0t0/tap/sss
```

(The `user/tap/formula` form auto-taps on first install, so no separate
`brew tap` is needed.)

## Formulae

### My tools

- [`mac-fan`](Formula/mac-fan.rb) — CLI fan controller for macOS
  ([source](https://github.com/j3tm0t0/mac-fan-cli))
- [`pix68kcli`](Formula/pix68kcli.rb) — CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi
  ([source](https://github.com/j3tm0t0/pix68k/tree/main/tools/pix68kcli))
- [`sss`](Formula/sss.rb) — Keep MFA STS session tokens fresh in `~/.aws/credentials` (macOS and Linux)
  ([source](https://github.com/j3tm0t0/sss))

### Third-party (mirrored here for convenience)

- [`sesstok`](Formula/sesstok.rb) (by [moznion](https://github.com/moznion)) —
  Get an AWS STS session token with MFA
  ([source](https://github.com/moznion/sesstok))
