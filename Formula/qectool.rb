class Qectool < Formula
  desc "Flasher, AT terminal and UniLog tool for Quectel EigenComm modules"
  homepage "https://github.com/yuzhan-tech/qectool"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.2/qectool-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "dbc3a24c9a721fde18b1c123cdf2c47f76ce5f1cc2511281af6846d0e7d97bbd"
    else
      url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.2/qectool-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "b5c8023b385c193bce4b2088100c6ca577aaae9581713cbac8a5b0795e08dda3"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.2/qectool-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6eeb01d7a0f04a50fa56e1d8ffbdd7131d33f10928cd0e29efcea1fd0db4c6aa"
  end

  def install
    bin.install "qectool"
  end

  test do
    system bin/"qectool", "--help"
  end
end
