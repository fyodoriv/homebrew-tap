# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.47.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.3/agentbrew-hook-1.47.3-aarch64-apple-darwin.tar.gz"
      sha256 "99dac088d3003b92530ee1b0d5e398573a30eae460c16eb4f1e576a083d09cbb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.3/agentbrew-hook-1.47.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a56156a1bb0fe7de78ec0c591fa677aad7959bb60b4918409d2c687e954ff79"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
