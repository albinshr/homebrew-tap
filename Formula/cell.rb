class Cell < Formula
  desc "Cellular automata in your terminal"
  homepage "https://github.com/albinshr/cell"
  url "https://github.com/albinshr/cell/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cec93af231f4a2ded4340ec6b074fd56c6a083935fa03f5a3f41d8a836b06c24"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cell --version")
  end
end
