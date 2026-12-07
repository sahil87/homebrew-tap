class Wt < Formula
  desc "Git worktree management CLI"
  homepage "https://github.com/sahil87/wt"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/wt/releases/download/v#{version}/wt-darwin-arm64.tar.gz"
      sha256 "f9472f5fa7c333c580c77577f8b0195dbdc9afa5bacee629b2ed6f1be5f7b7d8"
    end
    on_intel do
      url "https://github.com/sahil87/wt/releases/download/v#{version}/wt-darwin-amd64.tar.gz"
      sha256 "22af2b07271c0d753b6d91dcd7ae9e7f16ac66a71fa4a4b082f467271c628a7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/wt/releases/download/v#{version}/wt-linux-arm64.tar.gz"
      sha256 "b51aa3d6488c8b5494657f44cf56b4e95cad082f0b6fbea3db8ef9ef02be570a"
    end
    on_intel do
      url "https://github.com/sahil87/wt/releases/download/v#{version}/wt-linux-amd64.tar.gz"
      sha256 "9c36d6eca7f618214419016d71aef2593ec95f96763b90ac0eb8105e30962100"
    end
  end

  link_overwrite "bin/wt"

  def install
    bin.install "wt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wt --version")
  end
end
