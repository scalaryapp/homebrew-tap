class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.56"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.56/scy-0.0.56-darwin-arm64.zip"
      sha256 "2fc38be7b7448dc2822c8f9d30a741ab7e152b0298b4f4e7263909403a3788be"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.56/scy-0.0.56-darwin-amd64.zip"
      sha256 "e3a51d98a170a5f8a79290badc45c13306bd934aaf8e35596609f54fd4d4b096"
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
