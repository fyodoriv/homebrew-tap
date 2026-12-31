# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.5/agentbrew-hook-3.8.5-aarch64-apple-darwin.tar.gz"
      sha256 "86578547ec36405beb31e155ba731e8bdaa96ce98e27488c226742af51b15e49"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.5/agentbrew-hook-3.8.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b758ffddb3a95f67de020af1a9290ef9081135552aac3c745e7301dabae1a594"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
