class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.5.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "e160ac1014e337b85c5cba72bc93516cdb96dcc7f6d540e556a9faf14ee0e0b8"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "dccf08c70d38a12ce9e6d9c983bcca812d8c2f6dbcd220c2cca4dd0c7b80b4af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "4ac94bfaa9d58901f7922bcdd163c820b2b1f49c943988af0fefcda9b6a4a98a"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "71c25f8a9d4006b0375731cd4382767a25f033f1f06ac25fb6f6554b224933e0"
    end
  end

  link_overwrite "bin/gig"

  def install
    bin.install "gig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gig --version")
  end
end
