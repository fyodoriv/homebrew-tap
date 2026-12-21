# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.12.0/agentbrew-hook-1.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd7fadcfa64ba1ae46064fc2c94dbd82a1f484660c9ea38677252705f58d92d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.12.0/agentbrew-hook-1.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dbe8ff995ed4291ea6486db58ea587d431945cc21294e27b18546feafdf1c03"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
