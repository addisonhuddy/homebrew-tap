class Kite < Formula
  desc "Small Kafka CLI for scripts, CI, and AI agents"
  homepage "https://github.com/addisonhuddy/kite"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.2/kite-macos-aarch64"
      sha256 "a08d943e9aa492d968176e175c600eec2f7414866b738287b464efaa94ec507d"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.2/kite-macos-x86_64"
      sha256 "094a26a0fc2181c8466ca2841ff03678ce6d59e4bce78fa9e7ae2d95bf3c0034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.2/kite-linux-aarch64"
      sha256 "9ffb3c7a52c0c41bbb87a5d36dbb90eaadf494172336d6956df35d5336e3757d"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.6.2/kite-linux-x86_64"
      sha256 "1b7fb01a2374b7a798116f1c0180c52ce3212c546fb002cba7f49a0a169ed649"
    end
  end

  def install
    bin.install File.basename(stable.url) => "kite"
  end

  test do
    assert_equal "kite #{version}", shell_output("#{bin}/kite --version").strip
  end
end
