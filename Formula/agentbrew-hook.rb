# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.19.0/agentbrew-hook-1.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "b13c17c0c5d72dec4987eed9679a13af5e3c835ee30d2920f6e50dbe774d730d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.19.0/agentbrew-hook-1.19.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d709fc07e4459722f2363d07d96edea202bbc3e667c23faf7f8ba6120abe4852"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
