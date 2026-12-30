# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.4/agentbrew-hook-3.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "c880c4bb323041e1e58dd8408afb10b9488070fa4732d6c83453ddc5ae4e91e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.4/agentbrew-hook-3.6.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb63962644a339319d06175eb944480088a4bfb2f105a92a418973799a755d0c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
