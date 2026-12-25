class Kite < Formula
  desc "Small Kafka CLI for scripts, CI, and AI agents"
  homepage "https://github.com/addisonhuddy/kite"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.0/kite-macos-aarch64"
      sha256 "c7d6ca5041da5f4f0470941927da125221e8967012ab3c2086e38f7fc63ccf10"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.0/kite-macos-x86_64"
      sha256 "c081eaa48a9a9729c00fe7b3f8ab2ce7094a9de3e729fa970fa305973c394b41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.0/kite-linux-aarch64"
      sha256 "a8774caf6f2bdf6730ef92c6d07975aa50e746cc01d5e8f2b2d969dd8787f8e1"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.0/kite-linux-x86_64"
      sha256 "1cb37f4eddb9c771c65cf90d5d10db9eb90cc6892baed30b56afe64a17345c8a"
    end
  end

  def install
    bin.install File.basename(stable.url) => "kite"
  end

  test do
    assert_equal "kite #{version}", shell_output("#{bin}/kite --version").strip
  end
end
