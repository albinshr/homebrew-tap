class Cell < Formula
  desc "Cellular automata in your terminal"
  homepage "https://github.com/albinshr/cell"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/albinshr/cell/releases/download/v0.2.0/cell_Darwin_arm64.tar.gz"
      sha256 "2aa2e202de3240d79fc1341714bc9d300df858893aaf0e0d5b38d1719a602ef2"
    end
    on_intel do
      url "https://github.com/albinshr/cell/releases/download/v0.2.0/cell_Darwin_x86_64.tar.gz"
      sha256 "3a263f1fcd488c0549aa0b5dc3608e777768b3ce11f9f445f016255b31c7e316"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albinshr/cell/releases/download/v0.2.0/cell_Linux_arm64.tar.gz"
      sha256 "0778ab3b913699ae0cf0fdde4372676a6500c442fb349800a8944ae29b66279a"
    end
    on_intel do
      url "https://github.com/albinshr/cell/releases/download/v0.2.0/cell_Linux_x86_64.tar.gz"
      sha256 "90caeb041e3c77faa329b1eb3e65fddc510c3ecc7cba702ad7a72a7fd652d1ec"
    end
  end

  def install
    bin.install "cell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cell --version")
  end
end
