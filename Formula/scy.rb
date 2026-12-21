class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.53"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.53/scy-0.0.53-darwin-arm64.zip"
      sha256 "0e6b67ee55ae650051353a9395f8ac75d5cb1dcc05ee9ab8d4dd29a8cc2f05f5"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.53/scy-0.0.53-darwin-amd64.zip"
      sha256 "48838845968a569152892944cb764c6482e565de675dcffb199bcf318df5b4e7"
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
