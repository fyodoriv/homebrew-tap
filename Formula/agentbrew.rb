# Written by agentbrew's release-on-need workflow. Do not edit by hand.
class Agentbrew < Formula
  desc "Sync skills, MCP servers, rules and commands across AI coding agents"
  homepage "https://github.com/fyodoriv/agentbrew"
  url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.0/agentbrew-1.13.0.tgz"
  sha256 "899de670465ed76f263a34dbb4af8f89dd472c75fb685e3ed24c1ab37efc0371"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew --version").strip
  end
end
