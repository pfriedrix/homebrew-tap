class Pfxrun < Formula
  desc "Warm Xcode build slots for git worktrees, and an iOS simulator per branch"
  homepage "https://github.com/pfriedrix/pfxrun"
  url "https://github.com/pfriedrix/pfxrun/releases/download/v0.2.0/pfxrun.tar.gz"
  version "0.2.0"
  sha256 "3ae72ada774a3f8be1daaad35776c48b9521f39cf93196220e253dac4776cc9c"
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
