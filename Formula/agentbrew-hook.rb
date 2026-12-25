# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.42.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.42.0/agentbrew-hook-1.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "46bac213dfa7a97503b1d4b43813c1ba5a3ac48a65a3cef3c2569648ab12815d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.42.0/agentbrew-hook-1.42.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c49db2aa95272222b0219997b1c69624e220f250217558f586b0c18cb3d2a89"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
