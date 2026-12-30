class Shabc < Formula
  desc "Compiler frontend for the SHAB language"
  homepage "https://github.com/Humbulan/shab-lang"
  version "0.1.0"

  on_macos do
    on_intel do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.1.0/shab-darwin-amd64.tar.gz"
      sha256 "266668577abe20f75c6b14028fcc5056e38a8b35c2900016f07ecc73332acb8f"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.1.0/shab-darwin-arm64.tar.gz"
      sha256 "a9c1f559003b8d9af4a7435805119268648adeeb190d7ffbdb50bf8d5a69c6e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.1.0/shab-linux-amd64.tar.gz"
      sha256 "9756a33bc799565cae28f5d97a22dcbb01f162943884ea5bac63da6147f2151d"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.1.0/shab-linux-arm64.tar.gz"
      sha256 "e946f0239c9a76decbd151a0135fde04e3cd2f8fa63e574977d1483f4b90073b"
    end
  end

  def install
    bin.install "shabc"
    bin.install "shabc-run" if File.exist?("shabc-run")
  end

  test do
    assert_match "SHAB Compiler", shell_output("#{bin}/shabc --version")
  end
end
