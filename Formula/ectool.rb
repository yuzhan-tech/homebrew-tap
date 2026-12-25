class Ectool < Formula
  desc "Generic EigenComm firmware flasher and UniLog decoder"
  homepage "https://github.com/yuzhan-tech/ectool"
  version "0.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.3/ectool-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "b702685da93ceec0410ddfbd880475deca1e49b179c68428035fd16df6f72fec"
    else
      url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.3/ectool-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "0c0606bfa449659135feddd47ca99c9f2b4e92181c225419c459db86b71e4dcd"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/ectool/releases/download/v0.3.3/ectool-v0.3.3-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "66fc5e072585f2a44b3038e408f6de9abf395d02f43305e7f1de2c25e049e3ea"
  end

  def install
    bin.install "ectool"
  end

  test do
    system bin/"ectool", "--help"
  end
end
