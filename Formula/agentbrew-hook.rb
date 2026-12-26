# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.49.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.49.0/agentbrew-hook-1.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce1e75af7e62e7bee363a21314ea634876933097dad86c4556638f5384fcbe6d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.49.0/agentbrew-hook-1.49.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fcf5bf4183d18427a0b042392ab79bca60e85015a9d20644f11b2a545b04205e"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
