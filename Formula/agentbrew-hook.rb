# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.40.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.40.1/agentbrew-hook-1.40.1-aarch64-apple-darwin.tar.gz"
      sha256 "5dbd1b85a3374d06934566a6d7968ccec2d34b3ab7d9e131bf92846e115cbdcf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.40.1/agentbrew-hook-1.40.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b9645f37742252001fdbea478338eb25a36d0f01944670b4e402e3ce4deb500"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
