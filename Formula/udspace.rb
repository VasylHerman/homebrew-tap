class Udspace < Formula
  desc "Keyboard-driven tiling window manager"
  homepage "https://vasylherman.github.io/udspace/"
  url "https://github.com/vasylherman/udspace/releases/download/v0.0.1/udspace-0.0.1-macos-universal.tar.gz"
  sha256 "ee4114636bd4775bb80fb307bdaf96eae9188b5d505d33ba756da3a6eb721111"
  license "MIT"

  depends_on :macos

  def install
    bin.install "udspace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/udspace --version")
  end
end
