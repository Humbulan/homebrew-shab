class Shab < Formula
  desc "Register-based VM for the SHAB language"
  homepage "https://github.com/Humbulan/shab-polyglot"
  version "0.2.0"

  on_macos do
    on_intel do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.2.0/shab-darwin-amd64"
      sha256 "f267e38d7fead0f5dc1b11ebb1cbeb5d222b7b05536dd940816beb302457839c"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.2.0/shab-darwin-arm64"
      sha256 "14a8df18fdec5f76dd2092df0d5f1b27866d8f52d11d985c6275b509107dbd12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.2.0/shab-linux-amd64"
      sha256 "52bdf5623d9fc20828572476fd96cc1abfd552da27287c27d41a70898c12e126"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.2.0/shab-linux-arm64"
      sha256 "af3f3bce6966d6b33533b7c72fc7a5b4c5f75c95bd4718ae5002ad3c44335490"
    end
  end

  def install
    bin.install Dir["shab-*"].first => "shab"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/shab 2>&1", 1)
  end
end
