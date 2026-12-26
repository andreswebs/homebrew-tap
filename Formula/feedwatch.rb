class Feedwatch < Formula
  desc "Agent-first command-line tool for watching RSS and Atom feeds"
  homepage "https://github.com/andreswebs/feedwatch"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.1.0/feedwatch-darwin-arm64-v0.1.0.tar.gz"
      sha256 "78e53d7f7f0e9e7c6633fb7cd40d21abbeb7637417baec00a84f75952bef3ebb"
    end
    on_intel do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.1.0/feedwatch-darwin-amd64-v0.1.0.tar.gz"
      sha256 "b70a77db5dd39ed833076415aba2a471fcd9188f98ed3e5b3bb010e3248ccd37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.1.0/feedwatch-linux-arm64-v0.1.0.tar.gz"
      sha256 "9da92933708b5fbb76f8644513eff8036e8e5bde5b8cfc813203d3072e261296"
    end
    on_intel do
      url "https://github.com/andreswebs/feedwatch/releases/download/v0.1.0/feedwatch-linux-amd64-v0.1.0.tar.gz"
      sha256 "93333b6ce1a744f58dfab8803a5bfbb6833d41980e273ff98d443ede9db57409"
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
