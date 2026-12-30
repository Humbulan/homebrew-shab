# homebrew-shab

Homebrew tap for [SHAB](https://github.com/Humbulan/shab-lang) — the SHAB language compiler.

## Install

    brew install Humbulan/shab/shabc

Installs `shabc` (the compiler) and `shabc-run` (the compile-and-execute wrapper).

To actually *run* `.shab` programs, you also need the [shab VM](https://github.com/Humbulan/shab-polyglot) on your `PATH`.

## Usage

    shabc hello.shab -o hello.ir
    shab hello.ir

    shabc-run hello.shab
    # r255 = 120

## Playground

[Live WASM playground](https://humbulan.github.io/shab-lang/) — try the language in your browser, no install.

## License

MIT
