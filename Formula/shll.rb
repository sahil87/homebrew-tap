class Shll < Formula
  desc "Meta-CLI for the HexoKit toolkit — update, shell-init, and version across all shll tools"
  homepage "https://github.com/sahil87/shll"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-darwin-arm64.tar.gz"
      sha256 "9916a7c1bc3ad6cd6e3e1a4ce218dbee979d1092cdea809d30ee28282b942de2"
    end
    on_intel do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-darwin-amd64.tar.gz"
      sha256 "41d8892c21a241e2744f5b0044c8e6ea95144d67c022283358663c0e88730a4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-linux-arm64.tar.gz"
      sha256 "5c90cf2db13acaa8de3ca8bfd8cc6dc1f1782f8fa952c9f96043ce2809d74d5b"
    end
    on_intel do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-linux-amd64.tar.gz"
      sha256 "7a629102e798fe6c9f1eb25393090b1d0e12fe4fc02155249ffd68fce2ce132d"
    end
  end

  def install
    bin.install "shll"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shll --version")
  end
end
