# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.1/agentbrew-hook-1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "c156c67c73200818ad469dc0530c9c0bf7ecc5f440e774b3843811df7e05ada3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.1/agentbrew-hook-1.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0786f4995e886d8fa96b73744f46f270494297bf19b83147c510e0de9c905bf7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
