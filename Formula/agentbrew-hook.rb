# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.14/agentbrew-hook-3.8.14-aarch64-apple-darwin.tar.gz"
      sha256 "5bedc5b6a293496c79d83436039d795e42448fa137db0f3c9a0c951f0bd176a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.14/agentbrew-hook-3.8.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06d17def644e94536b9d03025d953523ec704c64597986625289d973c9b868d6"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
