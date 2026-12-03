class AiDistiller < Formula
  desc "Ultra-fast tool for extracting essential APIs and structure from large codebases"
  homepage "https://github.com/janreges/ai-distiller"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/janreges/ai-distiller/releases/download/v1.6.0/aid-darwin-arm64-v1.6.0.tar.gz"
      sha256 "0dee856ddf77b369e2d61168ccf2374340dde421953716033e2982295e2b23f8"
    end
    on_intel do
      url "https://github.com/janreges/ai-distiller/releases/download/v1.6.0/aid-darwin-amd64-v1.6.0.tar.gz"
      sha256 "1345fff6d90e69ea2f2d3937880dee2c8f31c673f91a09aa4e0fb1a1b2eff09c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/janreges/ai-distiller/releases/download/v1.6.0/aid-linux-arm64-v1.6.0.tar.gz"
      sha256 "1a127e903762c19e664848b9e60f969808129fb631ede9e7aafa7f3e20284605"
    end
    on_intel do
      url "https://github.com/janreges/ai-distiller/releases/download/v1.6.0/aid-linux-amd64-v1.6.0.tar.gz"
      sha256 "c7514ead218c0c8f89ea77daedfcf2a07adf7cae957d7d703a7050fde2ef341b"
    end
  end

  def install
    bin.install "aid"
  end

  def caveats
    <<~EOT
      AI Distiller (aid) is a tool for intelligently extracting essential APIs,
      types, and structure from large codebases.

      Supports 12+ programming languages and can compress 90-98% of code
      into AI-friendly context for development workflows.

      Author: Jan Reges (@janreges)
      Repository: https://github.com/janreges/ai-distiller
    EOT
  end

  test do
    system "#{bin}/aid", "--version"
  end
end
