class Hop < Formula
  desc "Locate, open, list, and operate on repos from hop.yaml"
  homepage "https://github.com/sahil87/hop"
  version "0.2.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/hop/releases/download/v#{version}/hop-darwin-arm64.tar.gz"
      sha256 "d8a238984cd503fedbf07382f49d1596a18632a3c75ec09bd80197823ad6c4af"
    end
    on_intel do
      url "https://github.com/sahil87/hop/releases/download/v#{version}/hop-darwin-amd64.tar.gz"
      sha256 "478f8d036d53708efe5ebd3637b3553e477e22e2938bb348fe1dadfd47b96eca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/hop/releases/download/v#{version}/hop-linux-arm64.tar.gz"
      sha256 "4d6ac3e531f31c0ac0d5cdcbb4ae5727b2b4827f8ef8cbe93db67c37bbd143b1"
    end
    on_intel do
      url "https://github.com/sahil87/hop/releases/download/v#{version}/hop-linux-amd64.tar.gz"
      sha256 "5d738e921ca550c16c1bb923437679df2f93079dbb6bb3f4558fa7cd7acaf718"
    end
  end

  def install
    bin.install "hop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hop --version")
  end
end
