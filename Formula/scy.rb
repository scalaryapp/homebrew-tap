class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.55"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.55/scy-0.0.55-darwin-arm64.zip"
      sha256 "1f5e992690009ec58e6a50d76fe4508824c19797c39502e8153942fb7702f75d"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.55/scy-0.0.55-darwin-amd64.zip"
      sha256 "f0dcc9567f6d2df404f6d1f8f34effcc0319cb69b4bc2a5ee1ba9cee3dfbb080"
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
