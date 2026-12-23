# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.26.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.5/agentbrew-hook-1.26.5-aarch64-apple-darwin.tar.gz"
      sha256 "22be1c7d0cb77bf233feb74a10503af218c5ebf6cdc8b6b065dcdb6ec2ee2c75"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.5/agentbrew-hook-1.26.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e650ea28e08967c16683e8dc7c1ce6717e9deca4aa3f7731ad89edd1a178ae66"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
