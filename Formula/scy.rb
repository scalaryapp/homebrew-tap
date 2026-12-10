class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.50"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.50/scy-0.0.50-darwin-arm64.zip"
      sha256 "00054007fd4f939e42d0f3dfa53fa698e1cbc42577bc7daa47767a785206354d"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.50/scy-0.0.50-darwin-amd64.zip"
      sha256 "be59ecd1b8e3a84939601126b8275337e242dbbc0bea23b63ee073edc0248cee"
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
