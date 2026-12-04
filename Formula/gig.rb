class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "4c05641d97b864239902b01f384c31f1c8192279292e8eeca86ac6c5be0ea130"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "533828ee1bf66f04b752c2903816ce0ae7b1bac1edec9c1cc649c085f79d216a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "de5e0eec45b99bf46fa5ef71c407deb991b5e02dc7e69599a52f87b17b876ee9"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "f24776b424243c67f82bfbc73931464f80c401d1df5bca77e6f497c73b859ec9"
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
