class Gig < Formula
  desc "Agent CLI roster: which agent plays which role, and how to start it"
  homepage "https://github.com/sahil87/gig"
  version "0.5.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-arm64.tar.gz"
      sha256 "2924a603be1a71a7bf7122d76f377873a3d9e13abd5a1cdcd77d20f09ebfc053"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-darwin-amd64.tar.gz"
      sha256 "54d995e3be1a484b5ff7c3cbb304ab43b492d40afb559016f24109055c8f68d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-arm64.tar.gz"
      sha256 "d170b88976dc9f91fb9a53ed54a6ff99928b3dd0aa4e4ebbe2e5f17846a47b6e"
    end
    on_intel do
      url "https://github.com/sahil87/gig/releases/download/v#{version}/gig-linux-amd64.tar.gz"
      sha256 "e31bea0ad6c737f5a5e5ba3a73f1a53cdf5588872e2459ccb430fa29ffff123b"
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
