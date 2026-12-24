class GompT3 < Formula
  desc "Connects T3 Code to Oh My Pi without code forks"
  homepage "https://github.com/rmc8/gomp-t3"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0/gomp-t3_1.8.0_darwin_arm64.tar.gz"
      sha256 "9fc519afd3c7858dc0ed69c92042ecf09c6fde79f61ea04e10ab88f862028f2b"
    end

    on_intel do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0/gomp-t3_1.8.0_darwin_amd64.tar.gz"
      sha256 "fffa189c3c340a81922b823ed6c74b58c060326d39d45dd93116c6f604f079e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0/gomp-t3_1.8.0_linux_arm64.tar.gz"
      sha256 "414706bbbe5531ef0ce7db01bb4642d92085b42aa690111955e1aeae4e0cbb15"
    end

    on_intel do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0/gomp-t3_1.8.0_linux_amd64.tar.gz"
      sha256 "b594f0e40805c1def7b66c6a12323fe8e9d36a2bdd2793097955a78083a405d9"
    end
  end

  def install
    bin.install "gomp-t3"
  end

  test do
    assert_match "gomp-t3 1.8.0", shell_output("#{bin}/gomp-t3 --version")
  end
end
