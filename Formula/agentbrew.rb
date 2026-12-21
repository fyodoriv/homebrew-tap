# Written by agentbrew's release-on-need workflow. Do not edit by hand.
class Agentbrew < Formula
  desc "Sync skills, MCP servers, rules and commands across AI coding agents"
  homepage "https://github.com/fyodoriv/agentbrew"
  url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.1/agentbrew-1.16.1.tgz"
  sha256 "969ca969d8e0fa79d8e98d79b1b09c21877d2e49d72e6a4fb2c2649e707d5a45"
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
