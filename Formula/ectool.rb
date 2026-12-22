class Ectool < Formula
  desc "Generic EigenComm firmware flasher and UniLog decoder"
  homepage "https://github.com/yuzhan-tech/ectool"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.1/ectool-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "9c4e2c6c975e825c0d83fc7e52c4ac65cca6ffc63d904632870260b71a179032"
    else
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.1/ectool-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "25fca0ee4833487f4a53e15f18c9eb0f77d0421e445e99c9a3b336f3a86eabf3"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.1/ectool-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "67082b13942c5fc914d5002bf68f545aab2d777ae9c03eb4ba85e25c925ae75b"
  end

  def install
    bin.install "ectool"
  end

  test do
    system bin/"ectool", "--help"
  end
end
