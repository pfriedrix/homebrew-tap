class Pfxrun < Formula
  desc "Warm Xcode build slots for git worktrees, and an iOS simulator per branch"
  homepage "https://github.com/pfriedrix/pfxrun"
  url "https://github.com/pfriedrix/pfxrun/releases/download/v0.5.0/pfxrun.tar.gz"
  version "0.5.0"
  sha256 "ba84464b454d40b111a9b8e30f4293d21f2c72f492e01402c8062e15533bc907"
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
