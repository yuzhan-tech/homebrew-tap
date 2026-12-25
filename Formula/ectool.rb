class Ectool < Formula
  desc "Generic EigenComm firmware flasher and UniLog decoder"
  homepage "https://github.com/yuzhan-tech/ectool"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.2/ectool-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "91a5e4c511da5e0ec51a65dcd01f8c9b1457840d17bf5d9bbe29962eaaa12418"
    else
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.2/ectool-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "765b80e9ce91d7418a558f36afa09778d9c633c636bc80315d4222e1f10facc3"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.2/ectool-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2f86dd30bbb24768b41aa57be07e6d809fbe49f1c2ed798ca627fa9cd217b502"
  end

  def install
    bin.install "ectool"
  end

  test do
    system bin/"ectool", "--help"
  end
end
