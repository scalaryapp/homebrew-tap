class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.49"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.49/scy-0.0.49-darwin-arm64.zip"
      sha256 "3a4d8493bbd3ba59a629754aea42c81ac010c47d508bf1b320ec3db99e4385c5"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.49/scy-0.0.49-darwin-amd64.zip"
      sha256 "e4b4a0e41a6dba7012b3b42521ae0a5b7609f4a816a864aca4022ded6bd76557"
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
