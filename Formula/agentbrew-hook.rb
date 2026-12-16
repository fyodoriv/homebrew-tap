# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.1/agentbrew-hook-1.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "534ea4d2514e9f46fc2fc094f16a2f780fe42cdedd07e50bb2ff47b2076e2fa8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.1/agentbrew-hook-1.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f8a9df3d21315fbcfb3643c64c340df9833e6c50ecef79cb35c32f8aa9eb1e8"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
