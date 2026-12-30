class AlgoTrainer < Formula
  desc "Practice algorithmic problems offline, with hints and progress tracking"
  homepage "https://github.com/andreswebs/algo-trainer"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/andreswebs/algo-trainer/releases/download/v0.1.0/algo-trainer-darwin-arm64-v0.1.0.tar.gz"
      sha256 "c91b979f150249315e4e0132689fc9f0910bb346b2f974799e8c02473aaa7f9b"
    end
    on_intel do
      url "https://github.com/andreswebs/algo-trainer/releases/download/v0.1.0/algo-trainer-darwin-amd64-v0.1.0.tar.gz"
      sha256 "431f54b6efc37f3fb2a3762659531c5ee7ca2dad9efb70a8d873eff9a3260198"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andreswebs/algo-trainer/releases/download/v0.1.0/algo-trainer-linux-arm64-v0.1.0.tar.gz"
      sha256 "51fa61795c45d98ce0c7c0a69fe6bfc7941aa34f2630429185ba9ac9f5438d44"
    end
    on_intel do
      url "https://github.com/andreswebs/algo-trainer/releases/download/v0.1.0/algo-trainer-linux-amd64-v0.1.0.tar.gz"
      sha256 "3d6c20fd3550db3be925828bbfb4953e35a8d75d36f08287e108c902aa62f7c7"
    end
  end

  def install
    bin.install "algo-trainer"
    generate_completions_from_executable(bin/"algo-trainer", "completions")
  end

  def caveats
    <<~EOT
      "algo-trainer run" builds your solutions with cmake and a C++ compiler.
      Install both to use it.

      Author: Andre Silva (@andreswebs)
      Repository: https://github.com/andreswebs/algo-trainer
    EOT
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/algo-trainer --version")
  end
end
