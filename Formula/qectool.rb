class Qectool < Formula
  desc "Flasher, AT terminal and UniLog tool for Quectel EigenComm modules"
  homepage "https://github.com/yuzhan-tech/qectool"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.1/qectool-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "1f000e721b1500237a658e4428c719a530e3c516898b1249e3a6e54b82f064d8"
    else
      url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.1/qectool-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "3d19de4a96b289f614b1d71f81b07665115958634b2a76116e77a193017dac06"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.1/qectool-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a5abb63613da3544879aa4ee59340b6465c5ba5ac07a51504e71e898d782cc58"
  end

  def install
    bin.install "qectool"
  end

  test do
    system bin/"qectool", "--help"
  end
end
