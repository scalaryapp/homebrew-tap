class Scy < Formula
  desc "Scalary CLI"
  homepage "https://scalary.com"
  version "0.0.51"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.51/scy-0.0.51-darwin-arm64.zip"
      sha256 "342d11817c800ce19093332be71a11a04ab2d93f01978429dca4349306cb8a04"
    end
    on_intel do
      url "https://scalary-binary-releases.s3.us-east-1.amazonaws.com/scy/0.0.51/scy-0.0.51-darwin-amd64.zip"
      sha256 "902744c061ec70384b2f081807b3603736c44b37df394d06d683141b2b3f8d55"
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
