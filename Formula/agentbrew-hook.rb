# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.30.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.7/agentbrew-hook-1.30.7-aarch64-apple-darwin.tar.gz"
      sha256 "a21ad97f7dd6c538fc90c55976138e94e1bd640c786ac5bf14e455f552576fdd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.7/agentbrew-hook-1.30.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37b1387d4ada93cd4e664939c703f8e934fef20a7798868dcc5b4c2a7c3ec789"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
