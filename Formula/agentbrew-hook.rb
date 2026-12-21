# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.14.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.14.3/agentbrew-hook-1.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "7a6964e82f9c3781977b92df23fda4c0aa8652c0c26588a51ca61152f54002e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.14.3/agentbrew-hook-1.14.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d60ade2e21631275ba0d07a91ab22d19bc68a68ff6018a4721254f2dc264f823"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
