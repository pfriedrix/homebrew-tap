class Pfxrun < Formula
  desc "Warm Xcode build slots for git worktrees, and an iOS simulator per branch"
  homepage "https://github.com/pfriedrix/pfxrun"
  url "https://github.com/pfriedrix/pfxrun/releases/download/v0.3.1/pfxrun.tar.gz"
  version "0.3.1"
  sha256 "d0e2a36d8f154709a95c363b8a2f9638894020fabb98f5f82955a03b6f21c484"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pfxrun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pfxrun --version")
  end
end
