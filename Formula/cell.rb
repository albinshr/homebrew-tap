class Cell < Formula
  desc "Cellular automata in your terminal"
  homepage "https://github.com/albinshr/cell"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/albinshr/cell/releases/download/v0.3.0/cell_Darwin_arm64.tar.gz"
      sha256 "8b41d38493ade559f65baf17b02f6d6194292460b75de89228ff037909253b77"
    end
    on_intel do
      url "https://github.com/albinshr/cell/releases/download/v0.3.0/cell_Darwin_x86_64.tar.gz"
      sha256 "b3ff1d44a0aafdf102f2b77dd3fbb0e2494b067f7d5f7dfb9c3350e969d0ec9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albinshr/cell/releases/download/v0.3.0/cell_Linux_arm64.tar.gz"
      sha256 "fd8320ff6cdfa3263a7935bf7d1096d8d1c9875e764d5ed490cb73fe0d2ce87a"
    end
    on_intel do
      url "https://github.com/albinshr/cell/releases/download/v0.3.0/cell_Linux_x86_64.tar.gz"
      sha256 "5c381bd0c58fd5149028c7a2c6b3da5243389c6a075e15608f631a9abc366f9a"
    end
  end

  def install
    bin.install "cell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cell --version")
  end
end
