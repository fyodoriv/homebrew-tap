# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.22.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.22.1/agentbrew-hook-1.22.1-aarch64-apple-darwin.tar.gz"
      sha256 "a9d17c59399691be9837b97f9c915b94fe873459fd5414eea26e1d3505cf88e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.22.1/agentbrew-hook-1.22.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d77b201687bda29ae56399f615bb32261ac311acccafcebf4e266860a3c6390d"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
