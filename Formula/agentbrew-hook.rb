# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.5/agentbrew-hook-3.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "baa63a2c7eb7463f8af9d8ba4a573007e1440c783ccc48237626caa50018ba27"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.5/agentbrew-hook-3.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f997c1dd97215a8a259282793b147bb9b7e5bdc95db6f053a1c7f5cd011e637"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
