# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.48.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.48.0/agentbrew-hook-1.48.0-aarch64-apple-darwin.tar.gz"
      sha256 "73fde985f5b5e3947924e42fc12b255fb2c2b9f46cbed41def4334daf350cc43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.48.0/agentbrew-hook-1.48.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4ba61dad32403e7187fea8f3c38ac30e55ed3ff2c442e30e976ba2a2935d8a4"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
