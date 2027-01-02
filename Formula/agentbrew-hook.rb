# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.0/agentbrew-hook-3.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "f27e5cf3869eb857b75c845b3b1ca4a13ea810c27d908582a58997267b2426ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.0/agentbrew-hook-3.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18d793c0407b0b8b0665d6f38612354a602718570580991ff74ded0d565e0fe3"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
