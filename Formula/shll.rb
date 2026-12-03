class Shll < Formula
  desc "Meta-CLI for the HexoKit toolkit — update, shell-init, and version across all shll tools"
  homepage "https://github.com/sahil87/shll"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-darwin-arm64.tar.gz"
      sha256 "1112ca4b399647184a5f4074abe344c02cc6a87c4ee4b1f97ca3f35dfef75661"
    end
    on_intel do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-darwin-amd64.tar.gz"
      sha256 "a303014e1df7df418d81e2d0bc291c780c864f5c79c6d0bf9231b6cf2be73a39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-linux-arm64.tar.gz"
      sha256 "ccca5883c9f1d7292af11b4d1af364f4e65ecb3d508e30ff9c03c9ee9aa8ac5b"
    end
    on_intel do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-linux-amd64.tar.gz"
      sha256 "34c69434772c1fba405dc83270ea140a4466dbf5d7f7d880c8d1b5f1b19ac177"
    end
  end

  def install
    bin.install "shll"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shll --version")
  end
end
