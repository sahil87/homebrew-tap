class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "bea43dd5f906369d287ab5c206002978cc4102d7b28ed0585bd9a5b4956de6c8"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "c58ee48e5cc00908c92010b924796ff42afb542d68b3808bc2443f36b271af56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "6ff37662c6a89d6caee5016c847b5546614d4a8da44aea1d6406842ffc4f8c98"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "374a1ed0737a0b6f8cec4787b09f98ac64718bc33a8e20a02f0ea9e33c39e552"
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
