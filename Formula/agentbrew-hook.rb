# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.26.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.2/agentbrew-hook-1.26.2-aarch64-apple-darwin.tar.gz"
      sha256 "93d57946576712a987f52887c8631020861b02515a0234a5999145535d406b9a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.2/agentbrew-hook-1.26.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7393529d6839386ea44109d67cc1ec97f8e5e8c939153209582a4713ae0c0c7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
