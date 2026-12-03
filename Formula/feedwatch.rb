class Feedwatch < Formula
  desc "Agent-first command-line tool for watching RSS and Atom feeds"
  homepage "https://github.com/andreswebs/feedwatch"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.0.8/feedwatch-darwin-arm64-v0.0.8.tar.gz"
      sha256 "84a6786a23604f339ab6c84f3d485020709cbb4e030630fe4deac9ca11d062d2"
    end
    on_intel do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.0.8/feedwatch-darwin-amd64-v0.0.8.tar.gz"
      sha256 "330d0ac58fa755e3748af2f86f8d3f1859b9392b7c8bb738cc4281d20aed53a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.0.8/feedwatch-linux-arm64-v0.0.8.tar.gz"
      sha256 "27e856691dc08c29b337fdd24e9cf762798003ee7f8b4520b3568eddb7d61e84"
    end
    on_intel do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.0.8/feedwatch-linux-amd64-v0.0.8.tar.gz"
      sha256 "a11a009e45233310b2aaed82c784c8dd9a94cff27910b1d33f5433d964d5ecda"
    end
  end

  def install
    bin.install "feedwatch"
  end

  def caveats
    <<~EOT
      feedwatch is an agent-first command-line tool for watching RSS and Atom
      feeds. It fetches, parses, normalizes, stores, deduplicates, and queries
      feed items, emitting structured JSON for consumption by an AI agent.

      Author: Andre Silva (@andreswebs)
      Repository: https://github.com/andreswebs/feedwatch
    EOT
  end

  test do
    assert_match "\"version\":\"v#{version}\"", shell_output("#{bin}/feedwatch --version")
  end
end
