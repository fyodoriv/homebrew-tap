# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.6/agentbrew-hook-1.16.6-aarch64-apple-darwin.tar.gz"
      sha256 "a3a4e24217b58c83e84ed97ac88798f4bfbd516a3efd652d4ae0d7d2c60dbe1c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.6/agentbrew-hook-1.16.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "297611351183a743d51858b8daeb7f9b5107ea7372151fd8f6d7cbed990fc857"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
