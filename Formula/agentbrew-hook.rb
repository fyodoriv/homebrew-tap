# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.3/agentbrew-hook-1.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "0c72849905bd48bc74c9c1a1a05c78e4741f91fec6ebd4694841b34161781118"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.3/agentbrew-hook-1.10.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "586c4d1e0db1920352bc12f90596fa6b605a2370cf278518c7a68f7bd9aaeeea"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
