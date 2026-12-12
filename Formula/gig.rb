class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.5.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "515d6b8dbf1e6f2e7c59a7985f21570447c1317b947106715aa914e5d28d038d"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "4c3c812aba5354bb939c84960b4b7771a0fae5ac1c2ddb9a10238a38d0944fe5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "c2d7a5b2839943cfa3f14162b709ab09fe1d7e3b4a311fe9adbfe36516bebc45"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "fdc0ec4ee2276b2d994d15bbed03e7c8f0ccf32cedeff18f00ceb1e12187d5c0"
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
