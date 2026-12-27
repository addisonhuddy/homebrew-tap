class Kite < Formula
  desc "Small Kafka CLI for scripts, CI, and AI agents"
  homepage "https://github.com/addisonhuddy/kite"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.7.0/kite-macos-aarch64"
      sha256 "2f4960c27bc0823e745a3a342a663736bcc6c4372c8c65743d1108b0cbf8a613"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.7.0/kite-macos-x86_64"
      sha256 "2251e501efa6e9394338badbc7486ef7a7b8dd30632dd8b8b4d23ea570172b6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.7.0/kite-linux-aarch64"
      sha256 "a141c9530f4ba15a651739c6a2cd441f0b7e9ad55ad3f857603d6b256148a8fc"
    end

    on_intel do
      url "https://github.com/addisonhuddy/kite/releases/download/v0.7.0/kite-linux-x86_64"
      sha256 "e0356e1a0a18ed63e23690efcff2af4c2e3036e0af44aaee1ff772120bdfe595"
    end
  end

  def install
    bin.install File.basename(stable.url) => "kite"
  end

  test do
    assert_equal "kite #{version}", shell_output("#{bin}/kite --version").strip
  end
end
