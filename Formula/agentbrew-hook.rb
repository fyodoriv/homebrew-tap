# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.13/agentbrew-hook-3.8.13-aarch64-apple-darwin.tar.gz"
      sha256 "b2c0f3d94040aedb5c213b98a03d73f392e0bf0c893e81afd473f569b6e23f89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.13/agentbrew-hook-3.8.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4216be8505d1e5db8d213c82afa4fc435b58cb22f12438e6707d7207c50d7f7f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
