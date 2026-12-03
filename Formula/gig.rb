class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "bc84b4882a49dbefca84e35b99b2fe4f0cf305dc247b944809a811311d7d7219"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "a577eeca6a6aca169f4f643e04a3e4ef0f6e235fa002011a90cd71fe9c5e0488"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "ac180dc931fc9e59962716160a3cd6c265769b5604d9dbfe2cde39d6929b9e44"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "d0a96d3bdbb2985bf2d5feb9edcef5b00e0b4dfa53925d660d2d28cc38a05fac"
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
