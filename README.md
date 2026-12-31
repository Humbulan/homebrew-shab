# homebrew-shab

Homebrew tap for [SHAB](https://github.com/Humbulan/shab-lang) — the SHAB language compiler + VM.

## Install

    brew install Humbulan/shab/shab
    brew install Humbulan/shab/shabc

- `shab` — the register-based VM (from [shab-polyglot](https://github.com/Humbulan/shab-polyglot))
- `shabc` — the compiler frontend + `shabc-run` wrapper

## Usage

    shabc hello.shab -o hello.ir
    shab hello.ir
    # r255 = 120

    shabc-run hello.shab
    # r255 = 120

## Playground

[Live WASM playground](https://humbulan.github.io/shab-lang/) — try the language in your browser, no install.

## License

MIT
