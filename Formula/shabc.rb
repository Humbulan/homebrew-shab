class Shabc < Formula
  desc "Compiler frontend for the SHAB language"
  homepage "https://github.com/Humbulan/shab-lang"
  version "0.2.0"

  on_macos do
    # No darwin-arm64 tarball yet — x86_64 binary runs under Rosetta 2
    url "https://github.com/Humbulan/shab-lang/releases/download/v0.2.0/shab-darwin-amd64.tar.gz"
    sha256 "26915fa9d5c7306b39ae989b1d1c307346a934bda4670c2959aa1258af37de7f"
  end

  on_linux do
    on_intel do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.2.0/shab-linux-amd64.tar.gz"
      sha256 "266ec175f5e7b9d46ee9e5df62ec36b601474454a7d0004dd70130878fd3f62b"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-lang/releases/download/v0.2.0/shab-linux-arm64.tar.gz"
      sha256 "1de1ed14cddfd0aeb02280cfcf6d31d596fca7fb8193ec160393465270fe379b"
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
