class Pfxrun < Formula
  desc "Warm Xcode build slots for git worktrees, and an iOS simulator per branch"
  homepage "https://github.com/pfriedrix/pfxrun"
  url "https://github.com/pfriedrix/pfxrun/releases/download/v0.3.0/pfxrun.tar.gz"
  version "0.3.0"
  sha256 "43cc7e27e377278c6a027d1137e0d3b451fcc485567c25df9ff74dafeed7ed3b"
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
