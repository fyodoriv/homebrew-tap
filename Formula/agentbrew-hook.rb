# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.1/agentbrew-hook-3.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "4813f188a444f3662635c2fb4d3874206298bc12fcfc323359e36f97fa491e1f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.1/agentbrew-hook-3.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cac642a3f3b6f50372ca43d3036d363dbe776589e8269497386019404e08883e"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
