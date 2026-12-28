# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.3/agentbrew-hook-2.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "d6c7db58db175c8b559989c0c872fd5507df6315045f41ea7956e4586ae301b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.3/agentbrew-hook-2.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9858bd9afcdf18c8a48fe138df1586cd844e7471b569eb44fc4b3e6de87eabf"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
