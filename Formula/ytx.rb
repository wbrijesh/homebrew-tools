class Ytx < Formula
  include Language::Python::Virtualenv

  desc "Print the transcript of a YouTube video"
  homepage "https://github.com/wbrijesh/ytx"
  url "https://github.com/wbrijesh/ytx/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f19b87f6308d61a90563ebc2bda3032e347471e779e02e5572e870c6fcc94a77"
  license "MIT"
  head "https://github.com/wbrijesh/ytx.git", branch: "main"

  depends_on "python@3.14"

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "defusedxml" do
    url "https://files.pythonhosted.org/packages/0f/d5/c66da9b79e5bdb124974bfe172b4daf3c984ebd9c2a06e2b8a4dc7331c72/defusedxml-0.7.1.tar.gz"
    sha256 "1bb3032db185915b62d7c6209c5a8792be6a32ab2fedacc84e01b52c51aa3e69"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end

  resource "youtube-transcript-api" do
    url "https://files.pythonhosted.org/packages/fa/40/ef192655a268084853b2f196b5770e97566c7ada51864a2a303f06ca6585/youtube_transcript_api-1.2.6.tar.gz"
    sha256 "5a31850bdf394ef3679c0356d681053e6f96d79fd93febdb9c8e32e69bd741a1"
  end
  def install
    virtualenv_install_with_resources
    man1.install "man/ytx.1"
  end

  test do
    assert_match "ytx #{version}", shell_output("#{bin}/ytx --version")
    # Input that isn't a video is a usage error (status 2), without network.
    assert_match "not a YouTube video URL or ID", shell_output("#{bin}/ytx not-a-url 2>&1", 2)
  end
end
