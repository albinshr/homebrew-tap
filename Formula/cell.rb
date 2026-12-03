class Cell < Formula
  desc "Cellular automata in your terminal"
  homepage "https://github.com/albinshr/cell"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/albinshr/cell/releases/download/v0.2.1/cell_Darwin_arm64.tar.gz"
      sha256 "95e7be176fd48df7fe0e4d6f1a16e8fa51c65edcad6579c5b895fc13211f7929"
    end
    on_intel do
      url "https://github.com/albinshr/cell/releases/download/v0.2.1/cell_Darwin_x86_64.tar.gz"
      sha256 "5d70bd0bf2aa9344a51ee00964bdcb15df77d6acfbed2963f45ea45e71a14599"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albinshr/cell/releases/download/v0.2.1/cell_Linux_arm64.tar.gz"
      sha256 "a8694ce48bd37e83b81f4b645a707622338d6f72c1a7e0a124c6dedc3b9169de"
    end
    on_intel do
      url "https://github.com/albinshr/cell/releases/download/v0.2.1/cell_Linux_x86_64.tar.gz"
      sha256 "4eb55d7ec1e7c7f19debb817ff759dd628b00ff4d542d9510f0a20b53dd70b4b"
    end
  end

  def install
    bin.install "cell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cell --version")
  end
end
