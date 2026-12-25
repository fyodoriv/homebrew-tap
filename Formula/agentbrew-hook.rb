# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.43.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.1/agentbrew-hook-1.43.1-aarch64-apple-darwin.tar.gz"
      sha256 "405eb748edd1e6314aa125fd30e7cebd4cd7fc64228b3d219c47d9cd7ea0bdbf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.1/agentbrew-hook-1.43.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "131647b6632f22d507baa55fe1639f22039d3551a87a70bdbcb6340e42c882f7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
