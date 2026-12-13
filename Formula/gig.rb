class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.5.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "cf2c9a7db1139697e220c2c0d680355e1d28a446c641311aa0ee23f23de5d60f"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "5a017b61c66028636d838d4f2d832b123a55a8224cf4c0181f470ab46df10097"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "3b018d20f8bc09b1f42fd00bd0d81aad5fe13175fd84bddfc9c3ab6b7d01cbe9"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "2ed417ff6375bdf9574dd48d4775d18a645ac953e9d1c7411ddf669e1a070f49"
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
