class Qectool < Formula
  desc "Flasher, AT terminal and UniLog tool for Quectel EigenComm modules"
  homepage "https://github.com/yuzhan-tech/qectool"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.0/qectool-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9ae1bbfc4de066e5bc349dd19404a5dc0e87b3bde5a003feb5fd3f84a89a312e"
    else
      url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.0/qectool-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1f5456c8442dd611f2d49500c9356bd72b2494fba870bed850d2915cf6a384bb"
    end
  end

  on_linux do
    url "https://github.com/yuzhan-tech/qectool/releases/download/v0.1.0/qectool-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4dbea3474915dc84a8776910406af91bfe16bae3a444ca87299978c1a7a0cba2"
  end

  def install
    bin.install "qectool"
  end

  test do
    system bin/"qectool", "--help"
  end
end
