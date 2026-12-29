# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.1/agentbrew-hook-3.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "14c0f9f05a6e1672640b83665272812bc3b990d7f35d73b4f9e667a96e8b4ba2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.1/agentbrew-hook-3.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7498c2a45961951122135c07420ca26cd1e8813ca1e2cc8b30db46836142eef8"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
