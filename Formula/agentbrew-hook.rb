# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.2.1/agentbrew-hook-3.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "a4ecc6dbc34b4149aa9cf27712b8029205bc49446216f471f30257300d78e920"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.2.1/agentbrew-hook-3.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "60420e42e33cb4b426998097bfede50e7fb3d75f2a601229f34429d90c7d2a6e"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
