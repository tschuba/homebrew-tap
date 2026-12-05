class Stackrig < Formula
  desc "Runs Coolify-generated compose stacks without Coolify"
  homepage "https://github.com/tschuba/stackrig"
  version "2.0.0"

  on_macos do
    on_arm do
      url "https://github.com/tschuba/stackrig/releases/download/v2.0.0/strig-2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "9dab0c456d1f2f020d0dd6c16eb5f331893b0449f47505785a3aa7c919eb3be5"
    end
    on_intel do
      url "https://github.com/tschuba/stackrig/releases/download/v2.0.0/strig-2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "56be62f42fc7edbef42421f665cbae5c398494cf7184f90c1af8338cad77ee84"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tschuba/stackrig/releases/download/v2.0.0/strig-2.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8255deff4338c77993fdad6b38ed711b9c20b0965792bde4549e492ff7e3a26b"
    end
    on_intel do
      url "https://github.com/tschuba/stackrig/releases/download/v2.0.0/strig-2.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "84802e53c141ab8b9b866f995ca1f3c7c1c07be561a0c2f905fcd6fef2dfce66"
    end
  end

  def install
    bin.install "strig"
  end

  test do
    assert_predicate bin/"strig", :exist?
  end
end
