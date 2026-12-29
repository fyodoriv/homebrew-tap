# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.5.1/agentbrew-hook-3.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "8626855a2d687bdfb1ade4d254454b69bfbef233b4f814d0f93d07c692f921d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.5.1/agentbrew-hook-3.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a5ba5e71d8c85a302d64fd9c816094a35dc19dc846558ae77e2eab85e3e14042"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
