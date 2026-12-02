class Stackrig < Formula
  desc "Runs Coolify-generated compose stacks without Coolify"
  homepage "https://github.com/tschuba/stackrig"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://github.com/tschuba/stackrig/releases/download/v1.2.0/strig-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "15509046be176db45423991ebcd7c51463de5fcd647d06d0136796db832e0a91"
    end
    on_intel do
      url "https://github.com/tschuba/stackrig/releases/download/v1.2.0/strig-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7876e6e6a95f273348ebe1e01ec8657d338dd55f6a9636321700abf0da44fd92"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tschuba/stackrig/releases/download/v1.2.0/strig-1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8b8c49a0e11f2402e0366d3688063b92fda8686e60e9777f3ab366fc047a7fd"
    end
    on_intel do
      url "https://github.com/tschuba/stackrig/releases/download/v1.2.0/strig-1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63e02062ebc58913925b197711069a7d22d492704401117cc88b36e1b30781e1"
    end
  end

  def install
    bin.install "strig"
  end

  test do
    assert_predicate bin/"strig", :exist?
  end
end
