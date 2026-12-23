class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.54"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.54/scy-0.0.54-darwin-arm64.zip"
      sha256 "7c974b833c91e46a4d42026186b7e2b759155122d49f73729d9b82da69c0f559"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.54/scy-0.0.54-darwin-amd64.zip"
      sha256 "f0b5cc4c6e955bda4490b4bff5460737cabb6954ab1f8553e2f54519fca81896"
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
