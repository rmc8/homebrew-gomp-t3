class GompT3 < Formula
  desc "Connects T3 Code to Oh My Pi without code forks"
  homepage "https://github.com/rmc8/gomp-t3"
  version "1.8.0-1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0-1/gomp-t3_1.8.0-1_darwin_arm64.tar.gz"
      sha256 "ee43b767093d7909a83d28403bb3cbfe615724e53e7f922a14582b3664e273da"
    end

    on_intel do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0-1/gomp-t3_1.8.0-1_darwin_amd64.tar.gz"
      sha256 "3b4105c6386eedab5e04880808cc3c960a54c386956b78c9402c2ee43a6f41b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0-1/gomp-t3_1.8.0-1_linux_arm64.tar.gz"
      sha256 "53e4f0c466dcd52c5469cb4931381b936389a562f631b148781633c5eb2ed470"
    end

    on_intel do
      url "https://github.com/rmc8/gomp-t3/releases/download/v1.8.0-1/gomp-t3_1.8.0-1_linux_amd64.tar.gz"
      sha256 "3a908674cf2ee5397c0e1e05207dbd5f1930b3d989498101cbada0852c7246bb"
    end
  end

  def install
    bin.install "gomp-t3"
  end

  test do
    assert_match "gomp-t3 1.8.0-1", shell_output("#{bin}/gomp-t3 --version")
  end
end
