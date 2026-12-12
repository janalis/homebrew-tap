class Porta < Formula
  desc "Terminal IDE for PHP projects"
  homepage "https://janalis.github.io/porta/"
  url "https://github.com/janalis/porta/releases/download/v0.2.3/porta.phar"
  version "0.2.3"
  sha256 "124ef7bbdf7b88cca6db51bcec5bfc657328e2107a5922eaf5e6987b5cf1ea57"
  license "MIT"

  depends_on "php"

  def install
    bin.install "porta.phar" => "porta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/porta --version")
  end
end
