class Ectool < Formula
  desc "Generic EigenComm firmware flasher and UniLog decoder"
  homepage "https://github.com/yuzhan-tech/ectool"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.0/ectool-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "1cf1571a9b2a746df49a64434451c7d5fcba0250ac7032715bd76460f239cc5b"
    else
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.0/ectool-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "cae926acb4fc404bb23aacd53b57e95923a8095e0ecd374d443d567360045108"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.0/ectool-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8a52c03e42e1652ece5d5081d7daebefa4deec8c097ec94b605b0f7dc89352a6"
  end

  def install
    bin.install "ectool"
  end

  test do
    system bin/"ectool", "--help"
  end
end
