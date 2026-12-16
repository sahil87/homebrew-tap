class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.5.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "3593b2bd0e26a9f52ddfcd098c0efd165579d30046ea66d1cd1f9a92d3dddff9"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "2f281c5285fd48312160749204d71b6ced5f76c858ebe36fcd95a087750f8e97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "6d4142c253bf968175b0301fe3f6a4dfb662bf589369ac05a957b265e8f9db25"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "ff5b80f88c0ffa20c0d2f1e81208146a4735903262dd1fe1bc2f28c24334c841"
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
