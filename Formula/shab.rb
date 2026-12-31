class Shab < Formula
  desc "Register-based VM for the SHAB language"
  homepage "https://github.com/Humbulan/shab-polyglot"
  version "0.3.0"

  on_macos do
    on_intel do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.3.0/shab-darwin-amd64"
      sha256 "2e38af54aa9ff7ac29b78e16d890e5d2f38d916edc1fb9c7259cc778b9028db3"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.3.0/shab-darwin-arm64"
      sha256 "c8f9ce550e4a66f8da656ca8a36c156e74018f8d1c58fa72d226bc3edd4f0296"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.3.0/shab-linux-amd64"
      sha256 "0551f22154a52141b6880e325de100a7ad76c2a97602bb46470a1a0a7c10721f"
    end
    on_arm do
      url "https://github.com/Humbulan/shab-polyglot/releases/download/v0.3.0/shab-linux-arm64"
      sha256 "659dcf51cf45abe799b51d43e6da4d17114cf0709fd4d55be65b070065768505"
    end
  end

  def install
    bin.install Dir["shab-*"].first => "shab"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/shab 2>&1", 1)
  end
end
