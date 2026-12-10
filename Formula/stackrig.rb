class Stackrig < Formula
  desc "Runs Coolify-generated compose stacks without Coolify"
  homepage "https://github.com/tschuba/stackrig"
  version "2.1.0"

  on_macos do
    on_arm do
      url "https://github.com/tschuba/stackrig/releases/download/v2.1.0/strig-2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "fbdedd63c5cec21c37f175d2e84c1803ac9c1c75b163dbd0e1a5f9be7f306866"
    end
    on_intel do
      url "https://github.com/tschuba/stackrig/releases/download/v2.1.0/strig-2.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "004e41310fe9430b1c6a0b603cdb53f6d4a93dd6083f965674ece5a71a87ade3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tschuba/stackrig/releases/download/v2.1.0/strig-2.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a87156ed9e072c8564bba8087dfd05ce241a6460a3dd31436335f692c36c38aa"
    end
    on_intel do
      url "https://github.com/tschuba/stackrig/releases/download/v2.1.0/strig-2.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c4973bb1f939d91d504644c1d301686ada085fe96f8098ab690a0fc2f520ff7"
    end
  end

  def install
    bin.install "strig"
  end

  test do
    assert_predicate bin/"strig", :exist?
  end
end
