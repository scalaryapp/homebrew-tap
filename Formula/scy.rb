class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.57"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.57/scy-0.0.57-darwin-arm64.zip"
      sha256 "01388ec3abe042ccb99f517ffec5805f8d41bc741d9f15375cf980e276520f13"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.57/scy-0.0.57-darwin-amd64.zip"
      sha256 "7c1bb07bfcef4cf2b6b9faed00d7cd13f96890994061394e546dca527ccd0d8e"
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
