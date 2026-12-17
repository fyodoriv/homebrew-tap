# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.5/agentbrew-hook-1.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "f4228d74987cb2fb7234ea5d5658d7389f02e32bceaa40f8c5ee12f2c816ba98"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.5/agentbrew-hook-1.9.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "923a4b3ac5942cf4a6b18507a9080871b3afac68ee11eed6be444cf12c4fe8e1"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
