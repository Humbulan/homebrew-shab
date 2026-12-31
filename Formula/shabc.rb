class Shabc < Formula
  desc "Compiler frontend for the SHAB language"
  homepage "https://github.com/Humbulan/shab-lang"
  version "0.3.0"

  on_macos do
    # No darwin-arm64 tarball yet — x86_64 binary runs under Rosetta 2
    url "https://github.com/Humbulan/shab-lang/releases/download/v0.3.0/shab-darwin-amd64.tar.gz"
    sha256 "edcbb2b02ee5fcd80ba0f1bab4bb08c3ca7320d34f062096c99ec044c71b7bf4"
  end

  on_linux do
    on_intel do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.3.0/shab-linux-amd64.tar.gz"
      sha256 "2da6f40529cd87f9129ad79ce17987149b42b29d68a78b2efac1b103e987aa24"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.3.0/shab-linux-arm64.tar.gz"
      sha256 "d4aa3a1d90e9633570233ea02d0d0df25c489a5702d1dfe49368d4bc8b95e049"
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
