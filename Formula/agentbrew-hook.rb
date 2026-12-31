# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.7/agentbrew-hook-3.8.7-aarch64-apple-darwin.tar.gz"
      sha256 "3832934b143c988347ca542ee207794cfd5db8729d52925f19e603fd69cdc247"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.7/agentbrew-hook-3.8.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7ddc60c063b993b19154949aa83b0a53a32d57ed7d952a1adbae6bdbed11b99"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
