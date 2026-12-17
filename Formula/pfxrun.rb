class Pfxrun < Formula
  desc "Warm Xcode build slots for git worktrees, and an iOS simulator per branch"
  homepage "https://github.com/pfriedrix/pfxrun"
  url "https://github.com/pfriedrix/pfxrun/releases/download/v0.4.0/pfxrun.tar.gz"
  version "0.4.0"
  sha256 "82ca0b015be2ff800b7c950a3ddbca38c810d300a48d2880cebeedfd4060fa4a"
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
