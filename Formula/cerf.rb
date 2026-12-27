class Cerf < Formula
  desc "A shell."
  homepage "https://github.com/cerfsh/cerf"
  version "0.7.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.0/cerf-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "7a1b463430d9be7a66a353e76ed28b961ed8aa1f68a99c03f702e5d8adee1f89"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.0/cerf-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "c57bea2cebdbbe91297b5e8e3aa4f52fe54928522f1816b3790a4062560cce2c"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.0/cerf-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2bf746f88eb595771233abdab3f7adaf03501820ff9ca059407d8d16787d266b"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.0/cerf-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e97ee0136d454f5fe508022811327df9e67f10446e8443351841505dea1f6441"
    end
  end

  def install
    bin.install "cerf"
  end
end
