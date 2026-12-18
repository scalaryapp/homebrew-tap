class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.52"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.52/scy-0.0.52-darwin-arm64.zip"
      sha256 "1cefda5318647331d37f87e7e6e9305252b9117db5902ef0e237cf2fc2e354ae"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.52/scy-0.0.52-darwin-amd64.zip"
      sha256 "a86426f2f6bde9340e86186a85b86b6f9173134f36149ce021694214e03d7b06"
    end
  end

  def install
    bin.install "scy"
    bin.install "docker-credential-scy"
  end

  test do
    system bin/"scy", "--help"
  end
end
