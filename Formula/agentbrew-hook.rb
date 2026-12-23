# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.26.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.3/agentbrew-hook-1.26.3-aarch64-apple-darwin.tar.gz"
      sha256 "07eb265629f03427e59c9683f208b459ebf02d05766468933df987a23f33f7c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.3/agentbrew-hook-1.26.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dc70300e8fa76167efd9fc31912134b72dffc7d643006ee984cf4e44f342d659"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
