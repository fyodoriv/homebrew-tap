# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.1/agentbrew-hook-3.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "64577326b279cf74f11ec553a3a8df6e1553f165cabbe09be4017eec3af59c23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.1/agentbrew-hook-3.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b20eb80692a8d08cdc3f41fc3bd8af5f81ee9ed44afc0e14f737c3aa809228f9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
