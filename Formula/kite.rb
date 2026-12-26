class Kite < Formula
  desc "Small Kafka CLI for scripts, CI, and AI agents"
  homepage "https://github.com/addisonhuddy/kite"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.1/kite-macos-aarch64"
      sha256 "4edd00b7372a56e8f172626e8a447cf00739193313b44ebd88379af761cda684"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.1/kite-macos-x86_64"
      sha256 "bd6e80b060e2edfc59ed46e8623340c778ba33d9c2ee9f96e2481549d1b089ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.1/kite-linux-aarch64"
      sha256 "2abeb942795a0f9aebbe681c539d14afecad53ebc8e68c9387c4f2bc547cd635"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.1/kite-linux-x86_64"
      sha256 "78b19aecfb6f4d3be05c9e4adcb0dc3c2ae7d219c3913e5333531816ba4792e6"
    end
  end

  def install
    bin.install File.basename(stable.url) => "kite"
  end

  test do
    assert_equal "kite #{version}", shell_output("#{bin}/kite --version").strip
  end
end
