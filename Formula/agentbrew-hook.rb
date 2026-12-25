# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.41.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.41.1/agentbrew-hook-1.41.1-aarch64-apple-darwin.tar.gz"
      sha256 "edd8343cc23b36711d3b08e215897774d58453b86315da665803738bd6e75b7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.41.1/agentbrew-hook-1.41.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c821ee3c537db2078eed76e5e0c9df148f37918b90b05215ca1018cb75f969f8"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
