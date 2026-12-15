# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.2.1/agentbrew-hook-1.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "dfbd8fc8eddec08e28b53f761f059aa9f3cc0af6e8d0725145b4e6a43ebcede7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.2.1/agentbrew-hook-1.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e666eeb656fda98ffba9fbf32b09a8926e8b1061fdf29a4d15dfdd649822a544"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
