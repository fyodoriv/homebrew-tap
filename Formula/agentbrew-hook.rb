# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.1/agentbrew-hook-3.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "b2bb965014636c213f5c37b27adafa0fcee873128dddd314dc41357530b01357"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.1/agentbrew-hook-3.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ba4062b69529ccf71c96ba12ed956b1c289d763f1e8a1c763436ad16ea513de"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
